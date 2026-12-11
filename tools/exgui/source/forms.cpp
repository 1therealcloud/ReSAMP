#include "exgui.h"

LRESULT CALLBACK FormProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    FormCtx* c = (FormCtx*)GetWindowLongPtrA(h, GWLP_USERDATA);
    if (m == WM_NCCREATE) {
        c = (FormCtx*)((CREATESTRUCTA*)l)->lpCreateParams;
        SetWindowLongPtrA(h, GWLP_USERDATA, (LONG_PTR)c);
    }
    if (c && c->proc) {
        bool handled = false;
        LRESULT r = c->proc(h, m, w, l, handled);
        if (handled) return r;
    }
    switch (m) {
    case WM_DRAWITEM:
        if (DrawLabelItem((DRAWITEMSTRUCT*)l)) return TRUE;
        break;
    case DM_GETDEFID:
        if (c && c->defId) return MAKELRESULT(c->defId, DC_HASDEFID);
        break;
    case WM_CTLCOLORSTATIC:
        SetBkColor((HDC)w, GetSysColor(COLOR_BTNFACE));
        SetTextColor((HDC)w, GetSysColor(COLOR_BTNTEXT));
        return (LRESULT)GetSysColorBrush(COLOR_BTNFACE);
    case WM_CLOSE:
        if (c) { c->result = IDCANCEL; c->done = true; }
        return 0;
    case WM_COMMAND:
        if (LOWORD(w) == IDCANCEL && c && c->escClose) { c->result = IDCANCEL; c->done = true; return 0; }
        break;
    }
    return DefWindowProcA(h, m, w, l);
}

static LRESULT CALLBACK FlatEditProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
    if (m == WM_NCCALCSIZE) {
        RECT* r = w ? &((NCCALCSIZE_PARAMS*)l)->rgrc[0] : (RECT*)l;
        InflateRect(r, -1, -1);
        return 0;
    }
    if (m == WM_NCPAINT) {
        HDC dc = GetWindowDC(h);
        RECT r;
        GetWindowRect(h, &r);
        OffsetRect(&r, -r.left, -r.top);
        DrawEdge(dc, &r, BDR_SUNKENOUTER, BF_RECT | BF_FLAT);
        ReleaseDC(h, dc);
        return 0;
    }
    return DefSubclassProc(h, m, w, l);
}

void MakeFlatEdit(HWND ed) {
    SetWindowSubclass(ed, FlatEditProc, 3, 0);
    SetWindowPos(ed, nullptr, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE | SWP_FRAMECHANGED);
}

HWND Lbl(HWND parent, const char* text, int x, int y, int w, int h, HFONT font, UINT align, int id, DWORD extra) {
    HWND hw = Ctl(parent, "STATIC", text, SS_OWNERDRAW | extra, x, y, w, h, id, font);
    SetWindowLongPtrA(hw, GWLP_USERDATA, (LONG_PTR)align);
    return hw;
}

bool DrawLabelItem(DRAWITEMSTRUCT* d) {
    if (d->CtlType != ODT_STATIC) return false;
    UINT align = (UINT)GetWindowLongPtrA(d->hwndItem, GWLP_USERDATA);
    FillRect(d->hDC, &d->rcItem, GetSysColorBrush(COLOR_BTNFACE));
    HGDIOBJ of = SelectObject(d->hDC, (HFONT)SendMessageA(d->hwndItem, WM_GETFONT, 0, 0));
    SetBkMode(d->hDC, TRANSPARENT);
    string t = GetText(d->hwndItem);
    RECT r = d->rcItem;
    if (IsWindowEnabled(d->hwndItem)) {
        SetTextColor(d->hDC, GetSysColor(COLOR_BTNTEXT));
        DrawTextA(d->hDC, t.c_str(), -1, &r, DT_EXPANDTABS | align);
    } else {
        OffsetRect(&r, 1, 1);
        SetTextColor(d->hDC, GetSysColor(COLOR_BTNHIGHLIGHT));
        DrawTextA(d->hDC, t.c_str(), -1, &r, DT_EXPANDTABS | align);
        OffsetRect(&r, -1, -1);
        SetTextColor(d->hDC, GetSysColor(COLOR_BTNSHADOW));
        DrawTextA(d->hDC, t.c_str(), -1, &r, DT_EXPANDTABS | align);
    }
    SelectObject(d->hDC, of);
    return true;
}

HWND MakeForm(FormCtx* c, const char* title, int cw, int ch, bool dialog, bool centerOnMain) {
    DWORD st = dialog ? (WS_POPUP | WS_CAPTION | WS_SYSMENU) : WS_POPUP;
    DWORD ex = dialog ? WS_EX_DLGMODALFRAME : 0;
    RECT r = { 0, 0, S(cw), S(ch) };
    AdjustWindowRectEx(&r, st, FALSE, ex);
    int w = r.right - r.left, h = r.bottom - r.top;
    RECT area = { 0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN) };
    if (centerOnMain && g_hMain && IsWindowVisible(g_hMain)) GetWindowRect(g_hMain, &area);
    int x = area.left + (area.right - area.left - w) / 2, y = area.top + (area.bottom - area.top - h) / 2;
    return CreateWindowExA(ex, "ExForm", title, st, x, y, w, h, g_hMain, nullptr, g_inst, c);
}

int RunModal(HWND f, FormCtx* c, HWND focus) {
    HWND owner = g_hMain;
    HWND prev = GetActiveWindow();
    if (prev == f || prev == owner || !IsWindowEnabled(prev)) prev = nullptr;
    if (owner) EnableWindow(owner, FALSE);
    if (prev) EnableWindow(prev, FALSE);
    ShowWindow(f, SW_SHOW);
    UpdateWindow(f);
    if (focus) SetFocus(focus);
    MSG msg = {};
    bool quit = false;
    while (!c->done) {
        BOOL r = GetMessageA(&msg, nullptr, 0, 0);
        if (r <= 0) { quit = true; break; }
        if (c->keyHook) c->keyHook(msg);
        if (!IsDialogMessageA(f, &msg)) {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
    }
    if (prev) EnableWindow(prev, TRUE);
    else if (owner) EnableWindow(owner, TRUE);
    DestroyWindow(f);
    if (prev) SetActiveWindow(prev);
    else if (owner) SetActiveWindow(owner);
    if (quit) PostQuitMessage((int)msg.wParam);
    return c->result;
}

static POINT AveCharSize(HFONT font) {
    HDC dc = GetDC(nullptr);
    HGDIOBJ of = SelectObject(dc, font);
    SIZE sz;
    GetTextExtentPoint32A(dc, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", 52, &sz);
    SelectObject(dc, of);
    ReleaseDC(nullptr, dc);
    return { sz.cx / 52, sz.cy };
}

static HWND RawCtl(HWND parent, const char* cls, const char* text, DWORD style, int x, int y, int w, int h, int id, HFONT font, DWORD ex = 0) {
    HWND hw = CreateWindowExA(ex, cls, text, WS_CHILD | WS_VISIBLE | style, x, y, w, h, parent, (HMENU)(INT_PTR)id, g_inst, nullptr);
    SendMessageA(hw, WM_SETFONT, (WPARAM)font, FALSE);
    return hw;
}

static HWND RawForm(FormCtx* c, const char* title, int cw, int ch) {
    DWORD st = WS_POPUP | WS_CAPTION | WS_SYSMENU, ex = WS_EX_DLGMODALFRAME;
    RECT r = { 0, 0, cw, ch };
    AdjustWindowRectEx(&r, st, FALSE, ex);
    int w = r.right - r.left, h = r.bottom - r.top;
    int x = (GetSystemMetrics(SM_CXSCREEN) - w) / 2, y = (GetSystemMetrics(SM_CYSCREEN) - h) / 2;
    return CreateWindowExA(ex, "ExForm", title, st, x, y, w, h, g_hMain, nullptr, g_inst, c);
}

bool InputQuery(const char* caption, const char* prompt, string& value) {
    FormCtx c;
    c.defId = IDOK;
    c.escClose = true;
    POINT du = AveCharSize(fSans11);
    HDC dc = GetDC(nullptr);
    HGDIOBJ of = SelectObject(dc, fSans11);
    RECT pr = { 0, 0, 0, 0 };
    DrawTextA(dc, prompt, -1, &pr, DT_CALCRECT | DT_SINGLELINE);
    TEXTMETRICA tm;
    GetTextMetricsA(dc, &tm);
    SelectObject(dc, of);
    ReleaseDC(nullptr, dc);
    int editH = tm.tmHeight + GetSystemMetrics(SM_CYBORDER) * 8;
    int px = MulDiv(8, du.x, 4), py = MulDiv(8, du.y, 8);
    int edTop = py + (pr.bottom - pr.top) + 5;
    int btTop = edTop + editH + 15;
    int bw = MulDiv(50, du.x, 4), bh = MulDiv(14, du.y, 8);
    HWND f = RawForm(&c, caption, MulDiv(180, du.x, 4), btTop + bh + 13);
    RawCtl(f, "STATIC", prompt, SS_LEFT, px, py, pr.right - pr.left, pr.bottom - pr.top, 0, fSans11);
    HWND ed = RawCtl(f, "EDIT", value.c_str(), WS_TABSTOP | ES_AUTOHSCROLL, px, edTop, MulDiv(164, du.x, 4), editH, 100, fSans11, WS_EX_CLIENTEDGE);
    SendMessageA(ed, EM_LIMITTEXT, 255, 0);
    RawCtl(f, "BUTTON", "OK", WS_TABSTOP | BS_DEFPUSHBUTTON, MulDiv(38, du.x, 4), btTop, bw, bh, IDOK, fSans11);
    RawCtl(f, "BUTTON", "Cancel", WS_TABSTOP, MulDiv(92, du.x, 4), btTop, bw, bh, IDCANCEL, fSans11);
    SendMessageA(ed, EM_SETSEL, 0, -1);
    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND && LOWORD(w) == IDOK) {
            value = GetText(ed);
            c.result = IDOK;
            c.done = true;
            handled = true;
        }
        return 0;
    };
    return RunModal(f, &c, ed) == IDOK;
}

int MessageDlg(const string& msg, MsgDlgType type, int buttons) {
    static const char* captions[] = { "Warning", "Error", "Information", "Confirm", nullptr };
    static const LPCSTR icons[] = { IDI_EXCLAMATION, IDI_HAND, IDI_ASTERISK, IDI_QUESTION, nullptr };
    struct Btn { int flag; const char* cap; int result; };
    static const Btn btns[] = { { mbYes, "&Yes", IDYES }, { mbNo, "&No", IDNO }, { mbOK, "OK", IDOK }, { mbCancel, "Cancel", IDCANCEL } };
    NONCLIENTMETRICSA ncm = { sizeof(ncm) };
    HFONT font = SystemParametersInfoA(SPI_GETNONCLIENTMETRICS, sizeof(ncm), &ncm, 0) ? CreateFontIndirectA(&ncm.lfMessageFont) : nullptr;
    if (!font) font = fSans11;
    POINT du = AveCharSize(font);
    int hMargin = MulDiv(8, du.x, 4), vMargin = MulDiv(8, du.y, 8);
    int hSpacing = MulDiv(10, du.x, 4), vSpacing = MulDiv(10, du.y, 8);
    int bw = MulDiv(50, du.x, 4);
    HDC dc = GetDC(nullptr);
    HGDIOBJ of = SelectObject(dc, font);
    int count = 0;
    for (auto& b : btns)
        if (buttons & b.flag) {
            RECT tr = { 0, 0, 0, 0 };
            DrawTextA(dc, b.cap, -1, &tr, DT_CALCRECT | DT_LEFT | DT_SINGLELINE);
            bw = std::max(bw, (int)(tr.right - tr.left + 8));
            count++;
        }
    int bh = MulDiv(14, du.y, 8), bSpacing = MulDiv(4, du.x, 4);
    RECT tr = { 0, 0, GetSystemMetrics(SM_CXSCREEN) / 2, 0 };
    DrawTextA(dc, msg.c_str(), (int)msg.size() + 1, &tr, DT_EXPANDTABS | DT_CALCRECT | DT_WORDBREAK);
    SelectObject(dc, of);
    ReleaseDC(nullptr, dc);
    LPCSTR iconId = icons[type];
    int iconSz = GetSystemMetrics(SM_CXICON);
    int itW = tr.right, itH = tr.bottom;
    if (iconId) { itW += iconSz + hSpacing; itH = std::max(itH, iconSz); }
    int groupW = count ? bw * count + bSpacing * (count - 1) : 0;
    int cw = std::max(itW, groupW) + hMargin * 2;
    int ch = itH + bh + vSpacing + vMargin * 2;
    FormCtx c;
    int defFlag = (buttons & mbOK) ? mbOK : (buttons & mbYes) ? mbYes : 0;
    int cancelFlag = (buttons & mbCancel) ? mbCancel : (buttons & mbNo) ? mbNo : mbOK;
    c.escClose = true;
    string title = captions[type] ? captions[type] : "SA-MP 0.3";
    HWND f = RawForm(&c, title.c_str(), cw, ch);
    if (iconId) {
        HWND img = RawCtl(f, "STATIC", nullptr, SS_ICON | SS_REALSIZECONTROL, hMargin, vMargin, iconSz, iconSz, 0, font);
        SendMessageA(img, STM_SETICON, (WPARAM)LoadIconA(nullptr, iconId), 0);
    }
    RawCtl(f, "STATIC", msg.c_str(), SS_LEFT, itW - tr.right + hMargin, vMargin, tr.right, tr.bottom, 0, font);
    int x = (cw - groupW) / 2, defId = 0, cancelId = 0;
    for (auto& b : btns)
        if (buttons & b.flag) {
            RawCtl(f, "BUTTON", b.cap, WS_TABSTOP | (b.flag == defFlag ? BS_DEFPUSHBUTTON : 0), x, itH + vMargin + vSpacing, bw, bh, 100 + b.result, font);
            if (b.flag == defFlag) defId = 100 + b.result;
            if (b.flag == cancelFlag) cancelId = b.result;
            x += bw + bSpacing;
        }
    c.defId = defId;
    c.proc = [&](HWND h, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND) {
            int id = LOWORD(w);
            if (id > 100) { c.result = id - 100; c.done = true; handled = true; }
            else if (id == IDCANCEL) { c.result = cancelId; c.done = true; handled = true; }
        } else if (m == WM_CLOSE) {
            c.result = IDCANCEL;
            c.done = true;
            handled = true;
        } else if (m == WM_APP_COPYDLG) {
            string div(27, '-');
            div += "\r\n";
            string caps;
            for (HWND k = GetWindow(h, GW_CHILD); k; k = GetWindow(k, GW_HWNDNEXT)) {
                char cls[16];
                GetClassNameA(k, cls, 16);
                if (!lstrcmpiA(cls, "Button")) caps += GetText(k) + "   ";
            }
            caps.erase(std::remove(caps.begin(), caps.end(), '&'), caps.end());
            MessageBeep(0);
            SetClipboardText(div + title + "\r\n" + div + msg + "\r\n" + div + caps + "\r\n" + div);
            handled = true;
        }
        return 0;
    };
    c.keyHook = [&](MSG& m) {
        if (m.message == WM_KEYDOWN && m.wParam == 'C' && GetKeyState(VK_CONTROL) < 0 && GetKeyState(VK_SHIFT) >= 0 && GetKeyState(VK_MENU) >= 0)
            PostMessageA(f, WM_APP_COPYDLG, 0, 0);
    };
    HWND focus = defId ? GetDlgItem(f, defId) : nullptr;
    int r = RunModal(f, &c, focus);
    if (font != fSans11) DeleteObject(font);
    return r;
}

LRESULT CALLBACK CopyEditProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
    if (m == WM_CONTEXTMENU) {
        HMENU pm = CreatePopupMenu();
        AppendMenuA(pm, MF_STRING | (GetText(h) != "- - -" ? 0 : MF_GRAYED), ID_COPY, "Copy");
        POINT p = { GET_X_LPARAM(l), GET_Y_LPARAM(l) };
        if (p.x == -1 && p.y == -1) { p = { 0, 0 }; ClientToScreen(h, &p); }
        int cmd = TrackPopupMenu(pm, TPM_RETURNCMD | TPM_RIGHTBUTTON, p.x, p.y, 0, h, nullptr);
        DestroyMenu(pm);
        if (cmd == ID_COPY) SetClipboardText(GetText(h));
        return 0;
    }
    return DefSubclassProc(h, m, w, l);
}

LRESULT CALLBACK DblToggleProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
    if (m == WM_LBUTTONDBLCLK) PostMessageA(g_hMain, WM_APP_TOGGLE, 0, 0);
    return DefSubclassProc(h, m, w, l);
}
