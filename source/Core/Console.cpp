#include "Console.h"

#include "Charset.h"
#include "IniFile.h"
#include "Log.h"
#include "Platform/platform.h"

#include <condition_variable>
#include <deque>
#include <mutex>
#include <thread>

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

// the log's lines, from any thread
static std::mutex s_mutex;
static std::deque<std::string> s_lines;
// the oldest one's number
static uint64 s_firstLine;

static std::vector<Command> s_commands;
static CIniFile::KeyList s_macros;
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

void CConVarBase::Toggle()
{
    SetText(GetText() == "0" ? "1" : "0");
}

void CConVarBase::Changed()
{
    if (m_pChangeProc)
        m_pChangeProc();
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
    if (strcmp(text, "on") == 0 || strcmp(text, "true") == 0)
        value = true;
    else if (strcmp(text, "off") == 0 || strcmp(text, "false") == 0)
        value = false;
    else
    {
        int32 number;
        if (!FromText(text, number))
            return false;
        value = number != 0;
    }
    return true;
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
    return ToText(m_value);
}

template <typename T>
std::string CConVar<T>::GetDefaultText() const
{
    return ToText(m_default);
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
    if (!FromText(pText, value))
        return false;
    Set(value);
    return true;
}

template <typename T>
void CConVar<T>::LoadText(const char* pText)
{
    T value;
    if (FromText(pText, value))
        m_value = Limit(value);
}

template class CConVar<bool>;
template class CConVar<int32>;
template class CConVar<float>;

CIniFile& CConsole::GetIni()
{
    return s_ini;
}

void CConsole::SaveIni()
{
    if (s_iniPath.empty())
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

static void PrintCommand(const Command& command)
{
    CLog::Print("%s  ---  %s", command.name.c_str(), command.description.empty() ? "[no description]" : command.description.c_str());
}

static void PrintVariable(const CConVarBase& variable)
{
    std::string limits = variable.GetLimitsText();
    CLog::Print("%s = %s (default %s%s%s)  ---  %s%s", variable.GetName(), variable.GetText().c_str(), variable.GetDefaultText().c_str(), limits.empty() ? "" : ", ",
                limits.c_str(), variable.GetDescription(), variable.HasFlag(CVAR_RESTART) ? " (from the next start)" : "");
}

static void CmdList(const char* params)
{
    std::vector<const Command*> sorted;
    for (const Command& command : s_commands)
        sorted.push_back(&command);
    std::sort(sorted.begin(), sorted.end(), [](const Command* a, const Command* b) { return a->name < b->name; });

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
        CmdList(params);
        return;
    }
    if (const Command* command = FindCommand(params))
        PrintCommand(*command);
    else if (const CConVarBase* variable = CConVarBase::Find(params))
        PrintVariable(*variable);
    else
        CLog::Print("! Unknown command '%s'", params);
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
    // nothing more to complete
    if (completions.size() == 1 && strcmp(completions[0].pText, text) == 0)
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

// "name" shows it or switches it, "name value" sets it
static void ExecuteVariable(CConVarBase& variable, const char* params)
{
    if (!*params && !variable.HasFlag(CVAR_TOGGLE))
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
    CLog::Print("%s = %s%s", variable.GetName(), variable.GetText().c_str(), variable.HasFlag(CVAR_RESTART) ? " (from the next start)" : "");
}

void CConsole::Execute(const char* text)
{
    std::string line = text;
    ExpandMacros(line);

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

void CConsole::SetUnknownCommandHandler(ConsoleUnknownCommandProc proc)
{
    s_pUnknownCommandProc = proc;
}

void CConsole::Submit(const char* text)
{
    if (s_pCin && s_pCin->IsWaiting())
        s_pCin->Push(text);
    else
        Execute(text);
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

    AddCommand("cmdlist", "show all console commands", CmdList, true);
    AddCommand("help", "show help message (use 'help <command>' to get command description)", CmdHelp, true);
    AddCommand("clear", "clear console output", CmdClear, true);
}

void CConsole::Shutdown()
{
    UnhookStreams();
    SaveIni();
}
