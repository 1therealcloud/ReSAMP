#include "Console.h"

#include "Charset.h"
#include "IniFile.h"
#include "Log.h"
#include "Platform/platform.h"
#include "_stl_extensions.h"

#include <condition_variable>
#include <deque>
#include <mutex>
#include <thread>
#include <type_traits>

#include <algorithm>
#include <iostream>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const char* const CONSOLE_MACRO_SECTION = "macro";

// the oldest lines go past this many
static const size_t CONSOLE_MAX_LINES = 2000;
// macros in macros, this deep
static const int CONSOLE_MAX_MACRO_DEPTH = 8;
// files run from files, this deep
static const int CONSOLE_MAX_FILE_DEPTH = 8;
static const size_t CONSOLE_MAX_HISTORY = 50;

struct Command
{
    std::string name;
    std::string description;
    ConsoleCommandProc proc;
    bool bBuiltIn;
    ConsoleNamedCommandProc namedProc;
};

static CIniFile s_ini;
static std::string s_iniPath;
static bool s_bHoldSaving;

// the log's lines, from any thread
static std::mutex s_mutex;
static std::deque<std::string> s_lines;
// the oldest one's number
static uint64 s_firstLine;

static std::vector<Command> s_commands;
static CIniFile::KeyList s_macros;
static std::vector<std::string> s_history;
static ConsoleUnknownCommandProc s_pUnknownCommandProc;

// the variables

// set before any static's constructor runs
static CConVarBase* s_pFirstVariable;

CConVarBase::CConVarBase(const char* pName, const char* pDescription, int32 flags, ChangeProc pChangeProc) :
    m_pName(pName), m_pDescription(pDescription), m_flags(flags), m_pChangeProc(pChangeProc)
{
    CConVarBase** ppNext = &s_pFirstVariable;
    while (*ppNext && strcmp((*ppNext)->m_pName, pName) < 0)
        ppNext = &(*ppNext)->m_pNext;
    m_pNext = *ppNext;
    *ppNext = this;
}

CConVarBase* CConVarBase::GetFirst()
{
    return s_pFirstVariable;
}

CConVarBase* CConVarBase::Find(const char* pName)
{
    for (CConVarBase* variable = s_pFirstVariable; variable; variable = variable->m_pNext)
    {
        if (strcmp(variable->m_pName, pName) == 0)
            return variable;
    }
    return NULL;
}

void CConVarBase::Changed()
{
    if (m_pChangeProc)
        m_pChangeProc(*this);
    if (HasFlag(CVAR_SAVE))
        CConsole::SaveIni();
}

static std::string ToText(int32 value)
{
    return std::to_string(value);
}

static std::string ToText(float value)
{
    char text[32];
    snprintf(text, sizeof(text), "%g", value);
    return text;
}

static bool FromText(const char* text, int32& value)
{
    char* end;
    long number = strtol(text, &end, 10);
    if (end == text || *end)
        return false;
    value = (int32)number;
    return true;
}

static bool FromText(const char* text, float& value)
{
    char* end;
    float number = strtof(text, &end);
    if (end == text || *end || !isfinite(number))
        return false;
    value = number;
    return true;
}

static bool FromText(const char* text, bool& value)
{
    static const char* const aOff[] = {"0", "off", "false", "no"};
    static const char* const aOn[] = {"1", "on", "true", "yes"};
    for (size_t i = 0; i < sizeof(aOff) / sizeof(aOff[0]); i++)
    {
        value = EqualNoCase(aOn[i], text);
        if (value || EqualNoCase(aOff[i], text))
            return true;
    }
    return false;
}

template <typename T>
CConVar<T>::CConVar(const char* pName, T defaultValue, const char* pDescription, int32 flags, ChangeProc pChangeProc) :
    CConVarBase(pName, pDescription, flags, pChangeProc), m_value(defaultValue), m_default(defaultValue), m_min(), m_max(), m_bLimits(false)
{}

template <typename T>
CConVar<T>::CConVar(const char* pName, T defaultValue, T min, T max, const char* pDescription, int32 flags, ChangeProc pChangeProc) :
    CConVarBase(pName, pDescription, flags, pChangeProc), m_value(defaultValue), m_default(defaultValue), m_min(min), m_max(max), m_bLimits(true)
{}

template <typename T>
T CConVar<T>::Limit(T value) const
{
    if (!m_bLimits)
        return value;
    return value < m_min ? m_min : (value > m_max ? m_max : value);
}

template <typename T>
void CConVar<T>::Set(T value)
{
    value = Limit(value);
    if (value == m_value)
        return;
    m_value = value;
    Changed();
}

template <typename T>
std::string CConVar<T>::GetText() const
{
    return ValueToText(m_value);
}

template <typename T>
std::string CConVar<T>::GetDefaultText() const
{
    return ValueToText(m_default);
}

template <typename T>
std::string CConVar<T>::GetLimitsText() const
{
    return m_bLimits ? ToText(m_min) + " to " + ToText(m_max) : std::string();
}

template <typename T>
bool CConVar<T>::SetText(const char* pText)
{
    T value;
    if (!TextToValue(pText, value))
        return false;
    Set(value);
    return true;
}

template <typename T>
void CConVar<T>::Reset()
{
    Set(m_default);
}

template <typename T>
void CConVar<T>::LoadText(const char* pText)
{
    T value;
    if (TextToValue(pText, value))
        m_value = Limit(value);
}

template <typename T>
void CConVar<T>::Toggle()
{
    Set(m_value == T() ? T(1) : T());
}

template <typename T>
bool CConVar<T>::IsSwitch() const
{
    return std::is_same<T, bool>::value;
}

template <typename T>
std::string CConVar<T>::ValueToText(T value) const
{
    return ToText(value);
}

template <typename T>
bool CConVar<T>::TextToValue(const char* pText, T& value) const
{
    return FromText(pText, value);
}

template class CConVar<bool>;
template class CConVar<int32>;
template class CConVar<float>;

static const char* const aSwitchNames[] = {"0", "1"};

CConVarList::CConVarList(const char* pName, bool bDefault, const char* pDescription, int32 flags, ChangeProc pChangeProc) :
    CConVarList(pName, bDefault, aSwitchNames, pDescription, flags, pChangeProc)
{}

bool CConVarList::IsSwitch() const
{
    return m_pNames == aSwitchNames;
}

std::string CConVarList::GetLimitsText() const
{
    std::string text;
    if (IsSwitch())
        return text;
    for (int32 i = 0; i < m_numNames; i++)
    {
        if (i > 0)
            text += ", ";
        text += m_pNames[i];
    }
    return text;
}

std::string CConVarList::ValueToText(int32 value) const
{
    return m_pNames[value];
}

bool CConVarList::TextToValue(const char* pText, int32& value) const
{
    if (IsSwitch())
    {
        bool bOn;
        if (!FromText(pText, bOn))
            return false;
        value = bOn;
        return true;
    }
    for (int32 i = 0; i < m_numNames; i++)
    {
        if (EqualNoCase(m_pNames[i], pText))
        {
            value = i;
            return true;
        }
    }
    int32 number;
    if (!FromText(pText, number) || number < 0 || number >= m_numNames)
        return false;
    value = number;
    return true;
}

CIniFile& CConsole::GetIni()
{
    return s_ini;
}

void CConsole::HoldSaving(bool bHold)
{
    s_bHoldSaving = bHold;
    if (!bHold)
        SaveIni();
}

void CConsole::SaveIni()
{
    if (s_iniPath.empty() || s_bHoldSaving)
        return;
    for (const CConVarBase* variable = CConVarBase::GetFirst(); variable; variable = variable->GetNext())
    {
        if (variable->HasFlag(CVAR_SAVE))
            s_ini.Set(CONSOLE_SECTION, variable->GetName(), variable->GetText().c_str());
    }
    s_ini.Save(s_iniPath.c_str());
}

// the output

// the log's listener
static void AddLine(const char* text)
{
    std::lock_guard<std::mutex> lock(s_mutex);
    s_lines.push_back(text);
    if (s_lines.size() > CONSOLE_MAX_LINES)
    {
        s_lines.pop_front();
        s_firstLine++;
    }
}

uint64 CConsole::GetLines(uint64 from, std::vector<std::string>& lines)
{
    std::lock_guard<std::mutex> lock(s_mutex);
    for (size_t i = from > s_firstLine ? (size_t)(from - s_firstLine) : 0; i < s_lines.size(); i++)
        lines.push_back(s_lines[i]);
    return s_firstLine;
}

void CConsole::Clear()
{
    std::lock_guard<std::mutex> lock(s_mutex);
    s_firstLine += s_lines.size();
    s_lines.clear();
}

// std::cout's and std::cerr's lines, the console's and the terminal's both
class COutputBuffer : public std::streambuf
{
public:
    std::streambuf* m_pTerminal = NULL;

    void Flush()
    {
        std::lock_guard<std::mutex> lock(m_mutex);
        if (!m_line.empty())
            PrintLine();
    }

protected:
    int overflow(int c) override
    {
        if (c == traits_type::eof())
            return traits_type::not_eof(c);
        char ch = (char)c;
        xsputn(&ch, 1);
        return c;
    }

    std::streamsize xsputn(const char* s, std::streamsize n) override
    {
        std::lock_guard<std::mutex> lock(m_mutex);
        if (m_pTerminal)
            m_pTerminal->sputn(s, n);
        for (std::streamsize i = 0; i < n; i++)
        {
            if (s[i] == '\n')
                PrintLine();
            else if (s[i] != '\r')
                m_line += s[i];
        }
        return n;
    }

    int sync() override
    {
        if (m_pTerminal)
            m_pTerminal->pubsync();
        return 0;
    }

private:
    std::mutex m_mutex;
    std::string m_line;

    void PrintLine()
    {
        CLog::Print("%s", m_line.c_str());
        m_line.clear();
    }
};

// std::cin's: what's typed in the console while something waits on it
class CInputBuffer : public std::streambuf
{
public:
    // the lines go to it, not to the commands
    bool IsWaiting()
    {
        std::lock_guard<std::mutex> lock(m_mutex);
        return m_numWaiting > 0;
    }

    void Push(const char* text)
    {
        std::lock_guard<std::mutex> lock(m_mutex);
        m_lines.push_back(std::string(text) + "\n");
        m_ready.notify_one();
    }

    void Close()
    {
        std::lock_guard<std::mutex> lock(m_mutex);
        m_bClosed = true;
        m_ready.notify_all();
    }

protected:
    int underflow() override
    {
        // the game's thread would never draw the console it waits on
        if (std::this_thread::get_id() == m_mainThread)
            return traits_type::eof();
        std::unique_lock<std::mutex> lock(m_mutex);
        m_numWaiting++;
        m_ready.wait(lock, [this] { return !m_lines.empty() || m_bClosed; });
        m_numWaiting--;
        if (m_lines.empty())
            return traits_type::eof();
        m_current = std::move(m_lines.front());
        m_lines.pop_front();
        setg(&m_current[0], &m_current[0], &m_current[0] + m_current.size());
        return traits_type::to_int_type(m_current[0]);
    }

private:
    std::mutex m_mutex;
    std::condition_variable m_ready;
    std::deque<std::string> m_lines;
    std::string m_current;
    int m_numWaiting = 0;
    bool m_bClosed = false;

public:
    std::thread::id m_mainThread;
};

// not statics: an exit past Shutdown still flushes the streams into them
static COutputBuffer* s_pCout;
static COutputBuffer* s_pCerr;
static COutputBuffer* s_pDebugOutput;
static CInputBuffer* s_pCin;
static std::streambuf* s_pOldCin;

static void DebugOutput(const char* text, size_t length)
{
    // windows gives it in the system's charset, the console is utf-8
    std::string ansi(text, length);
    std::string utf8(length * UTF8_MAX_CHAR + 1, '\0');
    s_pDebugOutput->sputn(utf8.data(), (std::streamsize)SystemToUtf8(ansi.c_str(), &utf8[0], utf8.size()));
}

void CConsole::HookStreams()
{
    s_pCout = new COutputBuffer;
    s_pCerr = new COutputBuffer;
    s_pCin = new CInputBuffer;
    s_pCin->m_mainThread = std::this_thread::get_id();
    s_pCout->m_pTerminal = std::cout.rdbuf(s_pCout);
    s_pCerr->m_pTerminal = std::cerr.rdbuf(s_pCerr);
    s_pOldCin = std::cin.rdbuf(s_pCin);
    // OutputDebugString's to the terminal as well
    if (!s_pDebugOutput)
        s_pDebugOutput = new COutputBuffer;
    s_pDebugOutput->m_pTerminal = s_pCerr->m_pTerminal;
    SetDebugOutputHandler(DebugOutput);
}

static void UnhookStreams()
{
    if (!s_pCout)
        return;
    // another thread may be in the handler still, it keeps its buffer
    SetDebugOutputHandler(NULL);
    s_pDebugOutput->Flush();
    // a thread still waiting on std::cin keeps it
    s_pCin->Close();
    std::cin.rdbuf(s_pOldCin);
    std::cout.rdbuf(s_pCout->m_pTerminal);
    std::cerr.rdbuf(s_pCerr->m_pTerminal);
    s_pCout->Flush();
    s_pCerr->Flush();
    delete s_pCout;
    delete s_pCerr;
    s_pCout = s_pCerr = NULL;
    s_pCin = NULL;
}

// the commands

static Command* FindCommand(const char* name)
{
    for (Command& command : s_commands)
    {
        if (command.name == name)
            return &command;
    }
    return NULL;
}

void CConsole::AddCommand(const char* name, const char* description, ConsoleCommandProc proc, bool bBuiltIn)
{
    if (Command* command = FindCommand(name))
    {
        command->description = description ? description : "";
        command->proc = proc;
        command->bBuiltIn = bBuiltIn;
        command->namedProc = NULL;
        return;
    }
    s_commands.push_back({name, description ? description : "", proc, bBuiltIn, NULL});
}

void CConsole::AddNamedCommand(const char* name, const char* description, ConsoleNamedCommandProc proc)
{
    AddCommand(name, description, NULL);
    FindCommand(name)->namedProc = proc;
}

bool CConsole::RemoveCommand(const char* name)
{
    for (auto it = s_commands.begin(); it != s_commands.end(); ++it)
    {
        if (it->name == name && !it->bBuiltIn)
        {
            s_commands.erase(it);
            return true;
        }
    }
    return false;
}

bool CConsole::HasCommand(const char* name)
{
    return FindCommand(name) || CConVarBase::Find(name);
}

void CConsole::SetCommandDescription(const char* name, const char* description)
{
    if (Command* command = FindCommand(name))
        command->description = description ? description : "";
}

// the window starts the second column at the tab, the spaces line it up in the log's file
static void PrintColumns(const std::string& first, const std::string& second)
{
    CLog::Print("%-30s\t%s", first.c_str(), second.c_str());
}

static void PrintCommand(const Command& command)
{
    PrintColumns(command.name, command.description.empty() ? "[no description]" : command.description);
}

static void PrintVariable(const CConVarBase& variable)
{
    std::string limits = variable.GetLimitsText();
    std::string text = std::string(variable.GetDescription()) + " (";
    if (!limits.empty())
        text += limits + "; ";
    text += "default " + variable.GetDefaultText();
    if (variable.HasFlag(CVAR_RESTART))
        text += ", from the next start";
    PrintColumns(std::string(variable.GetName()) + " = " + variable.GetText(), text + ")");
}

static std::vector<const Command*> GetSortedCommands()
{
    std::vector<const Command*> sorted;
    for (const Command& command : s_commands)
        sorted.push_back(&command);
    std::sort(sorted.begin(), sorted.end(), [](const Command* a, const Command* b) { return a->name < b->name; });
    return sorted;
}

static void PrintAll()
{
    std::vector<const Command*> sorted = GetSortedCommands();
    CLog::Print("* Console commands:");
    for (const Command* command : sorted)
    {
        if (command->bBuiltIn)
            PrintCommand(*command);
    }
    CLog::Print("\n* Console variables:");
    for (const CConVarBase* variable = CConVarBase::GetFirst(); variable; variable = variable->GetNext())
        PrintVariable(*variable);
    bool bHeader = false;
    for (const Command* command : sorted)
    {
        if (command->bBuiltIn)
            continue;
        if (!bHeader)
        {
            CLog::Print("\n* Custom console commands:");
            bHeader = true;
        }
        PrintCommand(*command);
    }
}

static void CmdHelp(const char* params)
{
    if (!*params)
    {
        PrintAll();
        return;
    }
    if (const Command* command = FindCommand(params))
        PrintCommand(*command);
    else if (const CConVarBase* variable = CConVarBase::Find(params))
        PrintVariable(*variable);
    else
        CLog::Print("! Unknown command '%s'", params);
}

static void CmdFind(const char* params)
{
    if (!*params)
    {
        CLog::Print("! find what? find <text>");
        return;
    }
    std::string text = ToLower(params);
    auto matches = [&text](const std::string& name, const std::string& description) {
        return ToLower(name).find(text) != std::string::npos || ToLower(description).find(text) != std::string::npos;
    };

    bool bFound = false;
    for (const Command* command : GetSortedCommands())
    {
        if (matches(command->name, command->description))
        {
            PrintCommand(*command);
            bFound = true;
        }
    }
    for (const CConVarBase* variable = CConVarBase::GetFirst(); variable; variable = variable->GetNext())
    {
        if (matches(variable->GetName(), variable->GetDescription()))
        {
            PrintVariable(*variable);
            bFound = true;
        }
    }
    if (!bFound)
        CLog::Print("! nothing with '%s'", params);
}

static void PrintValue(const CConVarBase& variable)
{
    CLog::Print("%s = %s%s", variable.GetName(), variable.GetText().c_str(), variable.HasFlag(CVAR_RESTART) ? " (from the next start)" : "");
}

static void CmdReset(const char* params)
{
    CConVarBase* variable = CConVarBase::Find(params);
    if (!variable)
    {
        CLog::Print("! no variable '%s'", params);
        return;
    }
    variable->Reset();
    PrintValue(*variable);
}

static void CmdToggle(const char* params)
{
    CConVarBase* variable = CConVarBase::Find(params);
    if (!variable)
    {
        CLog::Print("! no variable '%s'", params);
        return;
    }
    variable->Toggle();
    PrintValue(*variable);
}

static void CmdExec(const char* params)
{
    if (!CConsole::ExecuteFile(params))
        CLog::Print("! can't run '%s'", params);
}

static void CmdClear(const char* params)
{
    CConsole::Clear();
}

void CConsole::FindCompletions(const char* text, std::vector<ConsoleCompletion>& completions)
{
    completions.clear();
    size_t length = strlen(text);
    if (!length)
        return;

    for (const Command& command : s_commands)
    {
        if (strncmp(command.name.c_str(), text, length) == 0)
            completions.push_back({command.name.c_str(), command.bBuiltIn ? COMPLETION_BUILT_IN : COMPLETION_COMMAND});
    }
    for (const CConVarBase* variable = CConVarBase::GetFirst(); variable; variable = variable->GetNext())
    {
        if (strncmp(variable->GetName(), text, length) == 0)
            completions.push_back({variable->GetName(), COMPLETION_VARIABLE});
    }
    for (const auto& macro : s_macros)
    {
        if (strncmp(macro.first.c_str(), text, length) == 0)
            completions.push_back({macro.first.c_str(), COMPLETION_MACRO});
    }
    std::sort(completions.begin(), completions.end(), [](const ConsoleCompletion& a, const ConsoleCompletion& b) { return strcmp(a.pText, b.pText) < 0; });
    // nothing more to complete, a variable's shows its value
    if (completions.size() == 1 && completions[0].type != COMPLETION_VARIABLE && strcmp(completions[0].pText, text) == 0)
        completions.clear();
}

static bool IsWordChar(char c)
{
    return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';
}

// [macro]'s names as whole words become their text, the macros in that too
static void ExpandMacros(std::string& text)
{
    for (int depth = 0; depth < CONSOLE_MAX_MACRO_DEPTH; depth++)
    {
        bool bReplaced = false;
        for (const auto& macro : s_macros)
        {
            const std::string& name = macro.first;
            if (name.empty())
                continue;
            size_t pos = 0;
            while ((pos = text.find(name, pos)) != std::string::npos)
            {
                size_t end = pos + name.size();
                if ((pos > 0 && IsWordChar(text[pos - 1])) || (end < text.size() && IsWordChar(text[end])))
                {
                    pos = end;
                    continue;
                }
                text.replace(pos, name.size(), macro.second);
                pos += macro.second.size();
                bReplaced = true;
            }
        }
        if (!bReplaced)
            break;
    }
}

// "name" switches a switch and shows the rest, "name value" sets it
static void ExecuteVariable(CConVarBase& variable, const char* params)
{
    if (!*params && !variable.IsSwitch())
    {
        PrintVariable(variable);
        return;
    }
    if (!*params)
        variable.Toggle();
    else if (!variable.SetText(params))
    {
        CLog::Print("! '%s' is no value for %s", params, variable.GetName());
        return;
    }
    PrintValue(variable);
}

static void ExecuteLine(std::string line)
{
    size_t start = line.find_first_not_of(' ');
    if (start == std::string::npos)
        return;
    size_t end = line.find_last_not_of(' ');
    line = line.substr(start, end - start + 1);

    size_t space = line.find(' ');
    std::string name = line.substr(0, space);
    std::string params = space == std::string::npos ? std::string() : line.substr(line.find_first_not_of(' ', space));

    const Command* command = FindCommand(name.c_str());
    if (!command)
    {
        if (CConVarBase* variable = CConVarBase::Find(name.c_str()))
        {
            ExecuteVariable(*variable, params.c_str());
            return;
        }
        if (s_pUnknownCommandProc && s_pUnknownCommandProc(line.c_str()))
            return;
        CLog::Print("Unknown command '%s'", name.c_str());
        return;
    }
    if (command->namedProc)
        command->namedProc(name.c_str(), params.c_str());
    else
        command->proc(params.c_str());
}

// a ';' ends a line only before a known name, a script's or a plugin's command may have it in its text. At the end it's
// dropped after the console's own names
static bool IsSeparator(const std::string& line, size_t start, size_t pos)
{
    size_t next = line.find_first_not_of("; ", pos);
    if (next != std::string::npos)
        return CConsole::HasCommand(line.substr(next, line.find_first_of("; ", next) - next).c_str());
    size_t first = line.find_first_not_of(' ', start);
    std::string name = line.substr(first, line.find_first_of("; ", first) - first);
    const Command* command = FindCommand(name.c_str());
    return command ? command->bBuiltIn : CConVarBase::Find(name.c_str()) != NULL;
}

void CConsole::Execute(const char* text)
{
    std::string line = text;
    ExpandMacros(line);

    size_t start = 0;
    bool bQuoted = false;
    for (size_t i = 0; i < line.size(); i++)
    {
        if (line[i] == '"')
            bQuoted = !bQuoted;
        if (line[i] != ';' || bQuoted || !IsSeparator(line, start, i))
            continue;
        ExecuteLine(line.substr(start, i - start));
        start = i + 1;
    }
    ExecuteLine(line.substr(start));
}

static FILE* OpenConfig(const std::string& name)
{
    // the folder of the ini
    size_t slash = s_iniPath.find_last_of("/\\");
    std::string path = (slash == std::string::npos ? std::string() : s_iniPath.substr(0, slash + 1)) + name;
    FILE* file = GameFOpen(path.c_str(), "rb");
    return file ? file : GameFOpen((path + ".cfg").c_str(), "rb");
}

bool CConsole::ExecuteFile(const char* name)
{
    static int s_depth;
    if (!*name || s_depth >= CONSOLE_MAX_FILE_DEPTH)
        return false;
    FILE* file = OpenConfig(name);
    if (!file)
        return false;
    std::string data;
    char buffer[4096];
    size_t read;
    while ((read = fread(buffer, 1, sizeof(buffer), file)) > 0)
        data.append(buffer, read);
    fclose(file);

    s_depth++;
    size_t start = data.compare(0, 3, "\xEF\xBB\xBF") == 0 ? 3 : 0;
    while (start < data.size())
    {
        size_t end = data.find_first_of("\r\n", start);
        if (end == std::string::npos)
            end = data.size();
        std::string line = data.substr(start, end - start);
        std::replace(line.begin(), line.end(), '\t', ' ');
        size_t first = line.find_first_not_of(' ');
        // the comments' lines
        if (first != std::string::npos && line[first] != '#' && line[first] != ';' && line.compare(first, 2, "//") != 0)
            Execute(line.c_str());
        start = end + 1;
    }
    s_depth--;
    return true;
}

void CConsole::SetUnknownCommandHandler(ConsoleUnknownCommandProc proc)
{
    s_pUnknownCommandProc = proc;
}

void CConsole::Submit(const char* text)
{
    if (s_pCin && s_pCin->IsWaiting())
    {
        s_pCin->Push(text);
        return;
    }
    if (strspn(text, " ") != strlen(text) && (s_history.empty() || s_history.back() != text))
    {
        s_history.push_back(text);
        if (s_history.size() > CONSOLE_MAX_HISTORY)
            s_history.erase(s_history.begin());
    }
    Execute(text);
}

const std::vector<std::string>& CConsole::GetHistory()
{
    return s_history;
}

// the console

void CConsole::Init(const char* pIniPath)
{
    s_iniPath = pIniPath;
    s_ini.Load(pIniPath);
    CLog::SetListener(AddLine);

    for (CConVarBase* variable = CConVarBase::GetFirst(); variable; variable = variable->GetNext())
    {
        const std::string* value = variable->HasFlag(CVAR_SAVE) ? s_ini.Get(CONSOLE_SECTION, variable->GetName()) : NULL;
        if (value)
            variable->LoadText(value->c_str());
    }
    s_ini.GetKeys(CONSOLE_MACRO_SECTION, s_macros);

    AddCommand("help", "show all commands and variables, or one: help <name>", CmdHelp, true);
    AddCommand("cmdlist", "sampfuncs' name for help", CmdHelp, true);
    AddCommand("find", "find commands and variables by a part of the name or the description: find <text>", CmdFind, true);
    AddCommand("reset", "set a variable to its default: reset <name>", CmdReset, true);
    AddCommand("toggle", "switch a variable between 0 and 1: toggle <name>", CmdToggle, true);
    AddCommand("exec", "run the commands of a file from the user files: exec <file.cfg>", CmdExec, true);
    AddCommand("clear", "clear console output", CmdClear, true);
}

void CConsole::Shutdown()
{
    UnhookStreams();
    HoldSaving(false);
}
