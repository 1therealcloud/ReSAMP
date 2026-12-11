#include "exgui.h"

struct CreditLine { const char* Line; COLORREF Color; bool Bold; };
static const COLORREF COLOR_TITLE = 0x000080FF, COLOR_NAME = 0x00FFFFFF, COLOR_URL = 0x00FFAA00, SPACER = 666;
static const CreditLine CreditLines[] = {
    { "San Andreas", COLOR_NAME, true }, { "Multiplayer", COLOR_TITLE, true },
    { "", SPACER, false }, { "", SPACER, false },
    { "Coding:", COLOR_TITLE, true }, { "", SPACER, false }, { "Kalcor", COLOR_NAME, false }, { "spookie", COLOR_NAME, false },
    { "", SPACER, false }, { "", SPACER, false },
    { "Past coders:", COLOR_TITLE, true }, { "", SPACER, false }, { "Y_Less", COLOR_NAME, false },
    { "", SPACER, false }, { "", SPACER, false },
    { "Beta Testing:", COLOR_TITLE, true }, { "", SPACER, false },
    { "BlueG, cessil, CrazyBob", COLOR_NAME, false }, { "DamianC, dugi, d0", COLOR_NAME, false },
    { "Jay, JernejL, kaisersouse", COLOR_NAME, false }, { "KingJ, Matite, Mmartin", COLOR_NAME, false },
    { "RayW, Si|ent, Wicko", COLOR_NAME, false },
    { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false },
    { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false },
    { "www.sa-mp.com", COLOR_URL, true },
    { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false },
    { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false },
    { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false }, { "", SPACER, false },
};
static const int CREDIT_HIGH = (int)(sizeof(CreditLines) / sizeof(CreditLines[0])) - 1;

void AboutClick() {
    FormCtx c;
    HWND f = MakeForm(&c, "About SA-MP", 350, 246, false, true);
    int rollY = 300, tempCRY = 0;
    DWORD ticks = timeGetTime();
    HFONT norm = MkFont("Arial", 18, false, false, false, true);
    HFONT bold = MkFont("Arial", 18, true, false, false, true);
    SetTimer(f, 1, 10, nullptr);
    c.proc = [&](HWND h, UINT m, WPARAM, LPARAM l, bool& handled) -> LRESULT {
        switch (m) {
        case WM_TIMER: {
            DWORD t = timeGetTime();
            int scale = (int)((t - ticks) / 10.0 + 0.5);
            ticks = t;
            tempCRY += scale;
            if (tempCRY >= 5) {
                tempCRY = 0;
                rollY -= scale;
                if (rollY < -(CREDIT_HIGH * 12 + 50)) rollY = 300;
                InvalidateRect(h, nullptr, FALSE);
            }
            handled = true;
            return 0;
        }
        case WM_ERASEBKGND:
            handled = true;
            return 1;
        case WM_PAINT: {
            PAINTSTRUCT ps;
            HDC pdc = BeginPaint(h, &ps);
            RECT cr;
            GetClientRect(h, &cr);
            HBRUSH gray = CreateSolidBrush(RGB(128, 128, 128));
            FillRect(pdc, &cr, gray);
            DeleteObject(gray);
            int dw = cr.right - S(4), dh = cr.bottom - S(4);
            HDC dc = CreateCompatibleDC(pdc);
            HBITMAP bm = CreateCompatibleBitmap(pdc, dw, dh);
            HGDIOBJ ob = SelectObject(dc, bm);
            RECT all = { 0, 0, dw, dh };
            FillRect(dc, &all, (HBRUSH)GetStockObject(BLACK_BRUSH));
            SetBkMode(dc, TRANSPARENT);
            int top = rollY;
            for (int i = 0; i <= CREDIT_HIGH; i++) {
                if (CreditLines[i].Color != SPACER && top > -12 && top < 300) {
                    SetTextColor(dc, CreditLines[i].Color);
                    HGDIOBJ of = SelectObject(dc, CreditLines[i].Bold ? bold : norm);
                    RECT tr = { 0, S(top), cr.right, S(top) + S(24) };
                    DrawTextA(dc, CreditLines[i].Line, -1, &tr, DT_NOCLIP | DT_CENTER | DT_NOPREFIX);
                    SelectObject(dc, of);
                }
                top += 20;
            }
            BitBlt(pdc, S(2), S(2), dw, dh, dc, 0, 0, SRCCOPY);
            SelectObject(dc, ob);
            DeleteObject(bm);
            DeleteDC(dc);
            EndPaint(h, &ps);
            handled = true;
            return 0;
        }
        case WM_LBUTTONDOWN:
            SetCapture(h);
            handled = true;
            return 0;
        case WM_LBUTTONUP:
            if (GetCapture() == h) {
                ReleaseCapture();
                POINT p = { GET_X_LPARAM(l), GET_Y_LPARAM(l) };
                RECT cr;
                GetClientRect(h, &cr);
                if (PtInRect(&cr, p)) c.done = true;
            }
            handled = true;
            return 0;
        }
        return 0;
    };
    RunModal(f, &c);
    DeleteObject(norm);
    DeleteObject(bold);
}

void ServerPropertiesClick() {
    int idx = SelIdx();
    if (idx == -1) return;
    ServerInfo& s = Servers[idx];
    FormCtx c;
    c.defId = 10;
    HWND f = MakeForm(&c, "Server Properties - ( Just click \"Connect\"! )", 278, 227, true, false);
    SendMessageA(f, WM_SETFONT, (WPARAM)fVerdana11, FALSE);
    Lbl(f, "Address:", 16, 40, 45, 14, fArial11);
    Lbl(f, "Players:", 16, 56, 39, 14, fArial11);
    Lbl(f, "Ping:", 16, 72, 23, 14, fArial11);
    Lbl(f, "Mode:", 16, 88, 29, 14, fArial11);
    Lbl(f, "Language:", 16, 104, 51, 14, fArial11);
    Lbl(f, s.Map.c_str(), 80, 104, 185, 13, fArial11B);
    Lbl(f, s.Mode.c_str(), 80, 88, 185, 13, fArial11B);
    Lbl(f, IntToStr(s.Ping).c_str(), 80, 71, 185, 13, fArial11B);
    Lbl(f, (IntToStr(s.Players) + " / " + IntToStr(s.MaxPlayers)).c_str(), 80, 56, 185, 13, fArial11B);
    Lbl(f, s.HostName.c_str(), 16, 8, 251, 16, fArial13B, DT_CENTER);
    Lbl(f, "Server Password:", 16, 136, 89, 14, fArial11);
    Lbl(f, "RCON Password:", 16, 160, 85, 14, fArial11);
    Ctl(f, "BUTTON", "Connect", WS_TABSTOP | BS_DEFPUSHBUTTON, 16, 192, 75, 25, 10, fArial11);
    Ctl(f, "BUTTON", "Save", WS_TABSTOP, 112, 192, 75, 25, 11, fArial11);
    Ctl(f, "BUTTON", "Cancel", WS_TABSTOP, 192, 192, 75, 25, 12, fArial11);
    HWND ed[2];
    ed[0] = Ctl(f, "EDIT", s.ServerPassword.c_str(), WS_TABSTOP | ES_PASSWORD | ES_AUTOHSCROLL, 128, 135, 139, 16, 0, fArial13);
    ed[1] = Ctl(f, "EDIT", s.RconPassword.c_str(), WS_TABSTOP | ES_PASSWORD | ES_AUTOHSCROLL, 128, 159, 139, 16, 0, fArial13);
    for (HWND e : ed) MakeFlatEdit(e);
    EnableWindow(ed[0], s.Passworded);
    HWND addr = Ctl(f, "EDIT", AddrPort(s).c_str(), ES_READONLY | ES_AUTOHSCROLL, 80, 40, 185, 13, 0, fArial11B);
    SetWindowSubclass(addr, CopyEditProc, 1, 0);

    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND && LOWORD(w) >= 10 && LOWORD(w) <= 12) {
            if (LOWORD(w) != 12) {
                s.ServerPassword = GetText(ed[0]);
                s.RconPassword = GetText(ed[1]);
                FavoritesChanged = true;
                if (LOWORD(w) == 10) ConnectClick();
            }
            c.done = true;
            handled = true;
        }
        return 0;
    };
    RunModal(f, &c, GetDlgItem(f, 10));
}

LRESULT CALLBACK SpeedProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    LONG_PTR st = GetWindowLongPtrA(h, GWLP_USERDATA);
    enum { HOT = 1, DOWN = 2, DRAG = 4 };
    auto inside = [&](LPARAM lp) {
        RECT r;
        GetClientRect(h, &r);
        POINT p = { GET_X_LPARAM(lp), GET_Y_LPARAM(lp) };
        return PtInRect(&r, p) != 0;
    };
    auto set = [&](LONG_PTR n) { if (n != st) { SetWindowLongPtrA(h, GWLP_USERDATA, n); InvalidateRect(h, nullptr, FALSE); } };
    switch (m) {
    case WM_MOUSEMOVE: {
        LONG_PTR n = st;
        if (!(st & HOT)) {
            TRACKMOUSEEVENT t = { sizeof(t), TME_LEAVE, h, 0 };
            TrackMouseEvent(&t);
            n |= HOT;
        }
        if (st & DRAG) n = inside(l) ? (n | DOWN) : (n & ~DOWN);
        set(n);
        return 0;
    }
    case WM_MOUSELEAVE:
        set(st & ~HOT);
        return 0;
    case WM_LBUTTONDOWN:
    case WM_LBUTTONDBLCLK:
        SetCapture(h);
        set(st | DOWN | DRAG);
        return 0;
    case WM_LBUTTONUP:
        if (st & DRAG) {
            ReleaseCapture();
            bool in = inside(l);
            set(in ? ((st & ~(DOWN | DRAG)) | HOT) : (st & ~(DOWN | DRAG | HOT)));
            if (in) SendMessageA(GetParent(h), WM_COMMAND, MAKEWPARAM(GetDlgCtrlID(h), BN_CLICKED), (LPARAM)h);
        }
        return 0;
    case WM_CAPTURECHANGED:
        if ((HWND)l != h && (st & DRAG)) set(st & ~(DOWN | DRAG));
        return 0;
    case WM_ERASEBKGND:
        return 1;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC pdc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        HDC dc = CreateCompatibleDC(pdc);
        HBITMAP bm = CreateCompatibleBitmap(pdc, r.right, r.bottom);
        HGDIOBJ ob = SelectObject(dc, bm);
        FillRect(dc, &r, GetSysColorBrush(COLOR_BTNFACE));
        int state = !IsWindowEnabled(h) ? TS_DISABLED : (st & DOWN) ? TS_PRESSED : (st & HOT) ? TS_HOT : TS_NORMAL;
        RECT content = r;
        HTHEME th = OpenThemeData(h, L"TOOLBAR");
        if (th) {
            DrawThemeBackground(th, dc, TP_BUTTON, state, &r, nullptr);
            GetThemeBackgroundContentRect(th, dc, TP_BUTTON, state, &r, &content);
            CloseThemeData(th);
        } else if (st & (DOWN | HOT)) {
            DrawEdge(dc, &r, (st & DOWN) ? BDR_SUNKENOUTER : BDR_RAISEDINNER, BF_RECT);
        }
        int g = S(16);
        int x = content.left + (content.right - content.left - g + 1) / 2;
        int y = content.top + (content.bottom - content.top - g + 1) / 2;
        if (state == TS_PRESSED) { x++; if (!th) y++; }
        DrawBmp(dc, bmBrowse, x, y, g, g, true, BmpPixel(bmBrowse, 0, 15));
        BitBlt(pdc, 0, 0, r.right, r.bottom, dc, 0, 0, SRCCOPY);
        SelectObject(dc, ob);
        DeleteObject(bm);
        DeleteDC(dc);
        EndPaint(h, &ps);
        return 0;
    }
    }
    return DefWindowProcA(h, m, w, l);
}

void SettingsClick() {
    static bool reg = false;
    if (!reg) {
        WNDCLASSA wc = {};
        wc.style = CS_DBLCLKS;
        wc.lpfnWndProc = SpeedProc;
        wc.hInstance = g_inst;
        wc.hCursor = LoadCursor(nullptr, IDC_ARROW);
        wc.lpszClassName = "ExSpeed";
        RegisterClassA(&wc);
        reg = true;
    }
    FormCtx c;
    c.defId = 10;
    HWND f = MakeForm(&c, "Settings", 318, 251, true, false);
    HFONT v = fVerdana11;
    HWND bnSave = Ctl(f, "BUTTON", "Save", WS_TABSTOP | BS_DEFPUSHBUTTON, 8, 216, 75, 25, 10, v);
    Ctl(f, "BUTTON", "Cancel", WS_TABSTOP, 88, 216, 75, 25, 12, v);
    Ctl(f, "BUTTON", " Passwords ", BS_GROUPBOX, 8, 8, 305, 201, 0, v);
    Lbl(f, "San Andreas Installation Location:", 24, 80, 200, 13, v);
    Ctl(f, "ExSpeed", "", 0, 280, 96, 23, 21, 20);
    Lbl(f, "Model Cache Location:", 24, 120, 132, 13, v);
    Ctl(f, "ExSpeed", "", 0, 280, 136, 23, 21, 21);
    Lbl(f, "Download Proxy: (http://,https://,socks5://)", 24, 160, 260, 13, v);
    HWND cbServ = Ctl(f, "BUTTON", "Auto-Save Server Passwords", WS_TABSTOP | BS_AUTOCHECKBOX, 24, 32, 201, 17, 0, v);
    HWND cbRcon = Ctl(f, "BUTTON", "Auto-Save Rcon Passwords", WS_TABSTOP | BS_AUTOCHECKBOX, 24, 56, 201, 17, 0, v);
    HWND edInst = Ctl(f, "EDIT", "", WS_TABSTOP | ES_READONLY | ES_AUTOHSCROLL, 24, 96, 257, 21, 0, v, WS_EX_CLIENTEDGE);
    HWND edCache = Ctl(f, "EDIT", "", WS_TABSTOP | ES_READONLY | ES_AUTOHSCROLL, 24, 136, 257, 21, 0, v, WS_EX_CLIENTEDGE);
    HWND edProxy = Ctl(f, "EDIT", "", WS_TABSTOP | ES_AUTOHSCROLL | ES_NOHIDESEL, 24, 176, 257, 21, 0, v, WS_EX_CLIENTEDGE);
    SendMessageA(edProxy, EM_LIMITTEXT, 64, 0);

    bool b = false;
    if (RegReadBool("SaveServPasses", b)) Button_SetCheck(cbServ, b ? BST_CHECKED : BST_UNCHECKED);
    if (RegReadBool("SaveRconPasses", b)) Button_SetCheck(cbRcon, b ? BST_CHECKED : BST_UNCHECKED);
    SetText(edInst, ExtractFilePath(gta_sa_exe));
    SetText(edCache, model_cache);
    SetText(edProxy, artwork_proxy);

    c.proc = [&](HWND h, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m != WM_COMMAND) return 0;
        switch (LOWORD(w)) {
        case 10:
            RegWriteBool("SaveServPasses", Button_GetCheck(cbServ) == BST_CHECKED);
            RegWriteBool("SaveRconPasses", Button_GetCheck(cbRcon) == BST_CHECKED);
            RegWrite("artwork_proxy", GetText(edProxy));
            artwork_proxy = GetText(edProxy);
            c.done = true;
            handled = true;
            break;
        case 12:
            c.done = true;
            handled = true;
            break;
        case 20:
            GetGTAExe(h);
            SetText(edInst, ExtractFilePath(gta_sa_exe));
            handled = true;
            break;
        case 21:
            GetModelCacheFolder(h);
            SetText(edCache, model_cache);
            handled = true;
            break;
        }
        return 0;
    };
    RunModal(f, &c, bnSave);
}

int WebRunDialog(const string& text) {
    FormCtx c;
    c.defId = 12;
    HWND f = MakeForm(&c, "SA-MP URL", 382, 91, true, false);
    Lbl(f, text.c_str(), 11, 11, 358, 30, fArial11);
    HWND bnAdd = Ctl(f, "BUTTON", "Add to Favorites.", WS_TABSTOP, 142, 55, 100, 25, 10, fArial11);
    Ctl(f, "BUTTON", "Cancel", WS_TABSTOP, 249, 55, 75, 25, 11, fArial11);
    Ctl(f, "BUTTON", "Play", WS_TABSTOP | BS_DEFPUSHBUTTON, 61, 55, 75, 25, 12, fArial11);
    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND && LOWORD(w) >= 10 && LOWORD(w) <= 12) {
            static const int res[] = { IDYES, IDCANCEL, IDOK };
            c.result = res[LOWORD(w) - 10];
            c.done = true;
            handled = true;
        }
        return 0;
    };
    return RunModal(f, &c, bnAdd);
}
