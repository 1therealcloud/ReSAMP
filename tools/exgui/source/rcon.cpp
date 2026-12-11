#include "exgui.h"

#define WM_RCON_RECV  (WM_USER + 10)
#define WM_RCON_CMD   (WM_USER + 11)
#define WM_RCON_CLOSE (WM_USER + 12)

static HWND g_rconWnd;
static HANDLE g_rconInput;
static volatile bool g_rconStop;
static SOCKET g_rconSock = INVALID_SOCKET;
static sockaddr_in g_rconTo;
static BYTE g_rconIp[4];
static WORD g_rconPort;
static string g_rconPassword;

static void RconPrint(const string& s) {
    DWORD n;
    string line = s + "\n";
    WriteConsoleA(GetStdHandle(STD_OUTPUT_HANDLE), line.c_str(), (DWORD)line.size(), &n, nullptr);
}

static void RconSend(const string& cmd) {
    if (g_rconSock == INVALID_SOCKET) return;
    if (cmd.size() > 0xFFFF || g_rconPassword.size() > 0xFFFF) {
        RconPrint("ERROR: Command or password too long.");
        return;
    }
    string p = "SAMP";
    p.append((const char*)g_rconIp, 4);
    p.append((const char*)&g_rconPort, 2);
    p += 'x';
    WORD n = (WORD)g_rconPassword.size();
    p.append((const char*)&n, 2);
    p += g_rconPassword;
    n = (WORD)cmd.size();
    p.append((const char*)&n, 2);
    p += cmd;
    if (sendto(g_rconSock, p.data(), (int)p.size(), 0, (sockaddr*)&g_rconTo, sizeof(g_rconTo)) == SOCKET_ERROR)
        RconPrint("ERROR: sendto failed (" + IntToStr(WSAGetLastError()) + ").");
}

static void RconRecv() {
    char buf[1024];
    for (;;) {
        sockaddr_in from;
        int fl = sizeof(from);
        int len = recvfrom(g_rconSock, buf, sizeof(buf), 0, (sockaddr*)&from, &fl);
        if (len == SOCKET_ERROR) return;
        if (from.sin_addr.s_addr != g_rconTo.sin_addr.s_addr || from.sin_port != g_rconTo.sin_port) continue;
        if (len <= 13) continue;
        WORD n = *(WORD*)(buf + 11);
        if (n > len - 13) continue;
        RconPrint(string(buf + 13, n));
    }
}

static void RconDisconnect() {
    if (g_rconSock != INVALID_SOCKET) closesocket(g_rconSock);
    g_rconSock = INVALID_SOCKET;
}

static void RconConnect(const string& host, const string& port, const string& password) {
    RconDisconnect();
    RconPrint("\n SA:MP Command Line Remote Console Client");
    RconPrint(" ----------------------------------------");
    RconPrint(" (C) Copyright 2005-2006 SA:MP Team, v1.0\n");
    string h = host;
    hostent* he = gethostbyname(host.c_str());
    if (he) {
        in_addr in;
        memcpy(&in, he->h_addr, he->h_length);
        h = inet_ntoa(in);
    }
    unsigned long ip = inet_addr(h.c_str());
    unsigned a, b, c, d;
    if (ip == INADDR_NONE || sscanf(h.c_str(), "%u.%u.%u.%u", &a, &b, &c, &d) != 4 || a > 255 || b > 255 || c > 255 || d > 255) {
        RconPrint("ERROR: Bad host.");
        return;
    }
    int p = atoi(port.c_str());
    if (p <= 0 || p > 65535) {
        RconPrint("ERROR: Bad port.");
        return;
    }
    g_rconIp[0] = (BYTE)a; g_rconIp[1] = (BYTE)b; g_rconIp[2] = (BYTE)c; g_rconIp[3] = (BYTE)d;
    g_rconPort = (WORD)p;
    g_rconPassword = password;
    char buf[64];
    sprintf(buf, "Remote Console: %u.%u.%u.%u:%u...\n", a, b, c, d, (unsigned)g_rconPort);
    RconPrint(buf);

    g_rconTo = {};
    g_rconTo.sin_family = AF_INET;
    g_rconTo.sin_port = htons(g_rconPort);
    g_rconTo.sin_addr.s_addr = ip;
    g_rconSock = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    if (g_rconSock == INVALID_SOCKET) {
        RconPrint("ERROR: Can't create socket (" + IntToStr(WSAGetLastError()) + ").");
        return;
    }
    sockaddr_in sin = {};
    sin.sin_family = AF_INET;
    sin.sin_addr.s_addr = INADDR_ANY;
    if (bind(g_rconSock, (sockaddr*)&sin, sizeof(sin)) == SOCKET_ERROR) {
        RconPrint("ERROR: Can't bind socket (" + IntToStr(WSAGetLastError()) + ").");
        RconDisconnect();
        return;
    }
    BOOL connReset = FALSE;
    DWORD got = 0;
    WSAIoctl(g_rconSock, SIO_UDP_CONNRESET, &connReset, sizeof(connReset), nullptr, 0, &got, nullptr, nullptr);
    WSAAsyncSelect(g_rconSock, g_rconWnd, WM_RCON_RECV, FD_READ);
    RconSend("echo RCON admin connected to server.");
}

static DWORD WINAPI RconInputThread(void*) {
    HANDLE in = GetStdHandle(STD_INPUT_HANDLE);
    for (;;) {
        char buf[512];
        DWORD n = 0;
        if (!ReadConsoleA(in, buf, sizeof(buf) - 1, &n, nullptr) || g_rconStop) break;
        while (n > 0 && (buf[n - 1] == '\r' || buf[n - 1] == '\n')) n--;
        if (n > 0) PostMessageA(g_rconWnd, WM_RCON_CMD, 0, (LPARAM)new string(buf, n));
    }
    return 0;
}

static BOOL WINAPI RconCtrlHandler(DWORD type) {
    if (type == CTRL_CLOSE_EVENT) {
        // Windows terminates the whole process after this, save what the launcher saves on exit
        SendMessageTimeoutA(g_hMain, WM_APP_SAVESTATE, 0, 0, SMTO_BLOCK, 3000, nullptr);
        return FALSE;
    }
    if (type != CTRL_C_EVENT && type != CTRL_BREAK_EVENT) return FALSE;
    PostMessageA(g_rconWnd, WM_RCON_CLOSE, 0, 0);
    return TRUE;
}

static void RconCloseConsole() {
    RconDisconnect();
    if (!g_rconInput) return;
    // FreeConsole blocks while another thread is inside ReadConsole, so wake the reader with an Enter first
    g_rconStop = true;
    INPUT_RECORD r[2] = {};
    for (int i = 0; i < 2; i++) {
        r[i].EventType = KEY_EVENT;
        r[i].Event.KeyEvent.bKeyDown = i == 0;
        r[i].Event.KeyEvent.wRepeatCount = 1;
        r[i].Event.KeyEvent.wVirtualKeyCode = VK_RETURN;
        r[i].Event.KeyEvent.uChar.AsciiChar = '\r';
    }
    DWORD n;
    WriteConsoleInputA(GetStdHandle(STD_INPUT_HANDLE), r, 2, &n);
    WaitForSingleObject(g_rconInput, INFINITE);
    CloseHandle(g_rconInput);
    g_rconInput = nullptr;
    g_rconStop = false;
    FreeConsole();
}

static LRESULT CALLBACK RconProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_RCON_RECV:
        if (g_rconSock != INVALID_SOCKET) RconRecv();
        return 0;
    case WM_RCON_CMD: {
        string* cmd = (string*)l;
        RconSend(*cmd);
        delete cmd;
        return 0;
    }
    case WM_RCON_CLOSE:
        RconCloseConsole();
        return 0;
    }
    return DefWindowProcA(h, m, w, l);
}

static void OpenRconConsole(const string& host, const string& port, const string& password) {
    if (!g_rconWnd) {
        WNDCLASSA wc = {};
        wc.lpfnWndProc = RconProc;
        wc.hInstance = g_inst;
        wc.lpszClassName = "ExRcon";
        RegisterClassA(&wc);
        g_rconWnd = CreateWindowExA(0, "ExRcon", "", 0, 0, 0, 0, 0, HWND_MESSAGE, nullptr, g_inst, nullptr);
    }
    if (!g_rconInput) {
        if (!AllocConsole()) return;
        SetConsoleCtrlHandler(RconCtrlHandler, FALSE);
        SetConsoleCtrlHandler(RconCtrlHandler, TRUE);
        SetConsoleCtrlHandler(nullptr, FALSE);
        // a process attached to a console is killed when the console window is closed,
        // so the close button is removed and Ctrl+C closes the console instead
        DeleteMenu(GetSystemMenu(GetConsoleWindow(), FALSE), SC_CLOSE, MF_BYCOMMAND);
        g_rconInput = CreateThread(nullptr, 0, RconInputThread, nullptr, 0, nullptr);
    }
    SetForegroundWindow(GetConsoleWindow());
    RconConnect(host, port, password);
}

static LRESULT CALLBACK HostKeyProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
    if (m == WM_CHAR && w >= 32 && !isalnum((unsigned char)w) && !strchr(".:-_", (int)w)) return 0;
    return DefSubclassProc(h, m, w, l);
}

void RemoteConsoleClick() {
    FormCtx c;
    HWND f = MakeForm(&c, "Remote Console Config", 242, 107, true, false);
    HFONT v = fVerdana11;
    SendMessageA(f, WM_SETFONT, (WPARAM)v, FALSE);
    Lbl(f, "Host:Port -", 8, 16, 62, 13, v);
    Lbl(f, "Password -", 8, 48, 63, 13, v);
    HWND edHost = Ctl(f, "EDIT", "", WS_TABSTOP | ES_AUTOHSCROLL, 80, 11, 153, 21, 20, v, WS_EX_CLIENTEDGE);
    HWND edPass = Ctl(f, "EDIT", "", WS_TABSTOP | ES_AUTOHSCROLL | ES_PASSWORD, 80, 43, 153, 21, 21, v, WS_EX_CLIENTEDGE);
    HWND bnConnect = Ctl(f, "BUTTON", "Connect", WS_TABSTOP | WS_DISABLED, 80, 72, 75, 25, 10, v);
    Ctl(f, "BUTTON", "Cancel", WS_TABSTOP, 160, 72, 75, 25, 11, v);
    SetWindowSubclass(edHost, HostKeyProc, 1, 0);
    int idx = SelIdx();
    if (idx != -1) {
        SetText(edHost, AddrPort(Servers[idx]));
        SetText(edPass, Servers[idx].RconPassword);
    }
    EnableWindow(bnConnect, !GetText(edHost).empty() && !GetText(edPass).empty());
    string host, port, pass;
    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m != WM_COMMAND) return 0;
        switch (LOWORD(w)) {
        case 20: case 21:
            if (HIWORD(w) == EN_CHANGE) EnableWindow(bnConnect, !GetText(edHost).empty() && !GetText(edPass).empty());
            break;
        case 10: {
            string server = GetText(edHost);
            size_t p = server.find(':');
            if (p != string::npos) { host = server.substr(0, p); port = server.substr(p + 1, 5); }
            else { host = server; port = "5193"; }
            pass = GetText(edPass);
            c.result = IDOK;
            c.done = true;
            handled = true;
            break;
        }
        case 11:
            c.done = true;
            handled = true;
            break;
        }
        return 0;
    };
    if (RunModal(f, &c, edHost) == IDOK) OpenRconConsole(host, port, pass);
}
