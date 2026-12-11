#include "exgui.h"

int S(int v) { return MulDiv(v, g_dpi, 96); }

string IntToStr(long long v) { return std::to_string(v); }

int StrToIntDef(const string& s, int def) {
    if (s.empty()) return def;
    char* end = nullptr;
    long v = strtol(s.c_str(), &end, 10);
    if (*end || end == s.c_str()) return def;
    return (int)v;
}

string Trim(const string& s) {
    size_t a = 0, b = s.size();
    while (a < b && (unsigned char)s[a] <= ' ') a++;
    while (b > a && (unsigned char)s[b - 1] <= ' ') b--;
    return s.substr(a, b - a);
}

string Lower(string s) {
    for (auto& c : s) if (c >= 'A' && c <= 'Z') c = c - 'A' + 'a';
    return s;
}

string GetText(HWND h) {
    int n = GetWindowTextLengthA(h);
    string s(n, '\0');
    if (n) GetWindowTextA(h, &s[0], n + 1);
    return s;
}

void SetText(HWND h, const string& s) {
    if (GetText(h) != s) SetWindowTextA(h, s.c_str());
}

string ExtractFilePath(const string& p) {
    size_t i = p.find_last_of("\\/:");
    return i == string::npos ? string() : p.substr(0, i + 1);
}

bool FileExists(const string& p) {
    DWORD a = GetFileAttributesA(p.c_str());
    return a != INVALID_FILE_ATTRIBUTES && !(a & FILE_ATTRIBUTE_DIRECTORY);
}

HFONT MkFont(const char* face, int h, bool bold, bool italic, bool underline, bool aa) {
    LOGFONTA lf = {};
    lf.lfHeight = -S(h);
    lf.lfWeight = bold ? FW_BOLD : FW_NORMAL;
    lf.lfItalic = italic;
    lf.lfUnderline = underline;
    lf.lfCharSet = DEFAULT_CHARSET;
    lf.lfQuality = aa ? ANTIALIASED_QUALITY : DEFAULT_QUALITY;
    lstrcpynA(lf.lfFaceName, face, LF_FACESIZE);
    return CreateFontIndirectA(&lf);
}

HWND Ctl(HWND parent, const char* cls, const char* text, DWORD style, int x, int y, int w, int h, int id, HFONT font, DWORD ex) {
    HWND hw = CreateWindowExA(ex, cls, text, WS_CHILD | WS_VISIBLE | style, S(x), S(y), S(w), S(h),
                              parent, (HMENU)(INT_PTR)id, g_inst, nullptr);
    if (font) SendMessageA(hw, WM_SETFONT, (WPARAM)font, FALSE);
    return hw;
}

void Move(HWND h, int x, int y, int w, int hh) {
    SetWindowPos(h, nullptr, x, y, std::max(w, 0), std::max(hh, 0), SWP_NOZORDER | SWP_NOACTIVATE | SWP_NOCOPYBITS);
}

string ClipboardText() {
    string s;
    if (!OpenClipboard(g_hMain)) return s;
    HANDLE d = GetClipboardData(CF_TEXT);
    if (d) {
        const char* p = (const char*)GlobalLock(d);
        if (p) { s = p; GlobalUnlock(d); }
    }
    CloseClipboard();
    return s;
}

void SetClipboardText(const string& s) {
    if (!OpenClipboard(g_hMain)) return;
    EmptyClipboard();
    HGLOBAL g = GlobalAlloc(GMEM_MOVEABLE, s.size() + 1);
    if (g) {
        memcpy(GlobalLock(g), s.c_str(), s.size() + 1);
        GlobalUnlock(g);
        SetClipboardData(CF_TEXT, g);
    }
    CloseClipboard();
}

void MsgError(const string& s) { MessageDlg(s, mtError, mbOK); }

COLORREF DarkenColor(COLORREF c) {
    int r = GetRValue(c), g = GetGValue(c), b = GetBValue(c);
    if (r > 16 && g > 16 && b > 16) return RGB(r - 16, g - 16, b - 16);
    return c;
}

void DrawBmp(HDC dc, HBITMAP b, int x, int y, int dw, int dh, bool transparent, COLORREF key) {
    BITMAP bm;
    GetObject(b, sizeof(bm), &bm);
    HDC m = CreateCompatibleDC(dc);
    HGDIOBJ o = SelectObject(m, b);
    if (transparent) {
        TransparentBlt(dc, x, y, dw, dh, m, 0, 0, bm.bmWidth, bm.bmHeight, key);
    } else {
        SetStretchBltMode(dc, COLORONCOLOR);
        StretchBlt(dc, x, y, dw, dh, m, 0, 0, bm.bmWidth, bm.bmHeight, SRCCOPY);
    }
    SelectObject(m, o);
    DeleteDC(m);
}

COLORREF BmpPixel(HBITMAP b, int x, int y) {
    HDC m = CreateCompatibleDC(nullptr);
    HGDIOBJ o = SelectObject(m, b);
    COLORREF c = GetPixel(m, x, y);
    SelectObject(m, o);
    DeleteDC(m);
    return c;
}

bool RegRead(HKEY root, const char* key, const char* name, string& out) {
    HKEY k;
    if (RegOpenKeyExA(root, key, 0, KEY_READ, &k) != ERROR_SUCCESS) return false;
    char buf[1024];
    DWORD sz = sizeof(buf) - 1, type = 0;
    bool ok = RegQueryValueExA(k, name, nullptr, &type, (BYTE*)buf, &sz) == ERROR_SUCCESS && (type == REG_SZ || type == REG_EXPAND_SZ);
    RegCloseKey(k);
    if (ok) { buf[sz] = 0; out = buf; }
    return ok;
}

bool RegReadBool(const char* name, bool& out) {
    HKEY k;
    if (RegOpenKeyExA(HKEY_CURRENT_USER, REG_KEY, 0, KEY_READ, &k) != ERROR_SUCCESS) return false;
    DWORD v = 0, sz = sizeof(v), type = 0;
    bool ok = RegQueryValueExA(k, name, nullptr, &type, (BYTE*)&v, &sz) == ERROR_SUCCESS && type == REG_DWORD;
    RegCloseKey(k);
    if (ok) out = v != 0;
    return ok;
}

void RegWrite(const char* name, const string& v) {
    HKEY k;
    if (RegCreateKeyExA(HKEY_CURRENT_USER, REG_KEY, 0, nullptr, 0, KEY_WRITE, nullptr, &k, nullptr) != ERROR_SUCCESS) return;
    RegSetValueExA(k, name, 0, REG_SZ, (const BYTE*)v.c_str(), (DWORD)v.size() + 1);
    RegCloseKey(k);
}

void RegWriteBool(const char* name, bool v) {
    HKEY k;
    if (RegCreateKeyExA(HKEY_CURRENT_USER, REG_KEY, 0, nullptr, 0, KEY_WRITE, nullptr, &k, nullptr) != ERROR_SUCCESS) return;
    DWORD d = v ? 1 : 0;
    RegSetValueExA(k, name, 0, REG_DWORD, (const BYTE*)&d, sizeof(d));
    RegCloseKey(k);
}

string GetUserFilesPath() {
    char path[MAX_PATH];
    if (!SHGetSpecialFolderPathA(nullptr, path, CSIDL_PERSONAL, FALSE)) return "";
    return string(path) + "\\GTA San Andreas User Files\\SAMP\\";
}

void SetupUserFilesFolder(string path) {
    while (!path.empty() && (path.back() == '\\' || path.back() == '/')) path.pop_back();
    if (!path.empty()) SHCreateDirectoryExA(nullptr, path.c_str(), nullptr);
}

int CALLBACK BrowseCallbackProc(HWND hwnd, UINT msg, LPARAM, LPARAM data) {
    if (msg == BFFM_INITIALIZED) {
        SetWindowTextA(hwnd, "GTA: San Andreas Installation");
        SendMessageA(hwnd, BFFM_SETSELECTIONA, TRUE, data);
    }
    return 0;
}

bool BrowseForFolder(HWND owner, string& dir, const string& startDir, const string& title) {
    char display[MAX_PATH];
    BROWSEINFOA bi = {};
    bi.hwndOwner = owner;
    bi.pszDisplayName = display;
    bi.lpszTitle = title.c_str();
    bi.ulFlags = BIF_RETURNONLYFSDIRS;
    bi.lpfn = BrowseCallbackProc;
    bi.lParam = (LPARAM)startDir.c_str();
    PIDLIST_ABSOLUTE id = SHBrowseForFolderA(&bi);
    if (!id) return false;
    char path[MAX_PATH];
    bool ok = SHGetPathFromIDListA(id, path) != FALSE;
    CoTaskMemFree(id);
    if (ok) dir = path;
    return ok;
}

void GetGTAExe(HWND owner) {
    string tmp;
    if (!RegRead(HKEY_CURRENT_USER, "SOFTWARE\\Rockstar Games\\GTA San Andreas\\Installation", "ExePath", tmp))
        RegRead(HKEY_LOCAL_MACHINE, "SOFTWARE\\Rockstar Games\\GTA San Andreas\\Installation", "ExePath", tmp);
    // ExePath is stored with surrounding quotes
    tmp = tmp.size() >= 2 ? tmp.substr(1, tmp.size() - 2) : string();
    tmp = ExtractFilePath(tmp);

    string dir;
    if (BrowseForFolder(owner, dir, tmp, "Please locate your GTA: San Andreas installation...")) {
        gta_sa_exe = dir + "\\gta_sa.exe";
        RegWrite("gta_sa_exe", gta_sa_exe);
    }
}

void GetModelCacheFolder(HWND owner) {
    string dir;
    if (BrowseForFolder(owner, dir, GetUserFilesPath() + "cache", "Please locate your model cache...")) {
        model_cache = dir;
        RegWrite("model_cache", model_cache);
    }
}

string GetIPFromHost(const string& host) {
    if (g_badHosts.count(host)) return "";
    string res;
    if (inet_addr(host.c_str()) != INADDR_NONE) {
        res = host;
    } else {
        addrinfo hints = {}, *ai = nullptr;
        hints.ai_family = AF_INET;
        hints.ai_socktype = SOCK_DGRAM;
        if (getaddrinfo(host.c_str(), nullptr, &hints, &ai) == 0) {
            for (addrinfo* p = ai; p; p = p->ai_next)
                res = inet_ntoa(((sockaddr_in*)p->ai_addr)->sin_addr);
            freeaddrinfo(ai);
        }
    }
    if (res.empty()) g_badHosts.insert(host);
    return res;
}

static UINT_PTR CALLBACK ExplorerHook(HWND h, UINT m, WPARAM, LPARAM l) {
    if (m == WM_NOTIFY && ((OFNOTIFYA*)l)->hdr.code == CDN_INITDONE) {
        HWND dlg = GetParent(h);
        RECT r;
        GetWindowRect(dlg, &r);
        MONITORINFO mi = { sizeof(mi) };
        GetMonitorInfoA(MonitorFromWindow(g_hMain, MONITOR_DEFAULTTOPRIMARY), &mi);
        RECT& mr = mi.rcMonitor;
        SetWindowPos(dlg, nullptr, mr.left + ((mr.right - mr.left) - (r.right - r.left)) / 2,
                     mr.top + ((mr.bottom - mr.top) - (r.bottom - r.top)) / 3, 0, 0, SWP_NOACTIVATE | SWP_NOSIZE | SWP_NOZORDER);
    }
    return 0;
}

void HookFileDialog(OPENFILENAMEA& of) {
    of.Flags |= OFN_ENABLEHOOK;
    of.lpfnHook = ExplorerHook;
}
