#include "exgui.h"

void SectionRects(HWND hc, RECT* r, int n) {
    for (int i = 0; i < n; i++) {
        r[i] = {};
        SendMessageA(hc, HDM_GETITEMRECT, i, (LPARAM)&r[i]);
    }
}

void DrawRowBase(HDC dc, const RECT& r, int index, bool selected) {
    COLORREF bg = selected ? GetSysColor(COLOR_HIGHLIGHT)
                           : (index % 2 == 1 ? GetSysColor(COLOR_WINDOW) : DarkenColor(GetSysColor(COLOR_WINDOW)));
    HBRUSH b = CreateSolidBrush(bg);
    FillRect(dc, &r, b);
    DeleteObject(b);
    SetTextColor(dc, GetSysColor(selected ? COLOR_HIGHLIGHTTEXT : COLOR_WINDOWTEXT));
    SetBkMode(dc, TRANSPARENT);
}

void VLine(HDC dc, int x, int y1, int y2) { MoveToEx(dc, x, y1, nullptr); LineTo(dc, x, y2); }

void CellText(HDC dc, const RECT& sec, const RECT& row, const string& s) {
    RECT t = { sec.left + S(2), row.top + S(2), sec.right - S(2), row.bottom - S(2) };
    DrawTextA(dc, s.c_str(), -1, &t, DT_LEFT | DT_NOPREFIX | DT_SINGLELINE);
}

void OnDrawItem(DRAWITEMSTRUCT* d) {
    if (d->itemID == (UINT)-1) return;
    if (d->itemAction == ODA_FOCUS) { DrawFocusRect(d->hDC, &d->rcItem); return; }

    int index = (int)d->itemID;
    RECT r = d->rcItem;
    int w = r.right, h = r.bottom - r.top;
    HDC dc = CreateCompatibleDC(d->hDC);
    HBITMAP bm = CreateCompatibleBitmap(d->hDC, std::max(w, 1), std::max(h, 1));
    HGDIOBJ ob = SelectObject(dc, bm);
    HGDIOBJ of = SelectObject(dc, (HFONT)SendMessageA(d->hwndItem, WM_GETFONT, 0, 0));
    HPEN pen = CreatePen(PS_SOLID, 1, GetSysColor(COLOR_BTNHIGHLIGHT));
    HGDIOBJ op = SelectObject(dc, pen);
    RECT row = { 0, 0, w, h };
    bool sel = (d->itemState & ODS_SELECTED) != 0;
    bool drawn = false;

    if (d->CtlID == IDC_LBSERVERS) {
        if (index < (int)g_list.size() && g_list[index] < (int)Servers.size()) {
            const ServerInfo& s = Servers[g_list[index]];
            RECT sec[6];
            SectionRects(hHcServers, sec, 6);
            DrawRowBase(dc, row, index, sel);
            MoveToEx(dc, w, h - 1, nullptr); LineTo(dc, 0, h - 1);
            for (int i = 0; i < 6; i++) VLine(dc, sec[i].right - 1, 0, h);
            DrawBmp(dc, s.Passworded ? bmPadlocked : bmPadlock, S(7), S(1), S(13), S(14), false);
            CellText(dc, sec[1], row, s.HostName);
            CellText(dc, sec[2], row, IntToStr(s.Players) + " / " + IntToStr(s.MaxPlayers));
            CellText(dc, sec[3], row, s.Ping == 9999 ? "-" : IntToStr(s.Ping));
            CellText(dc, sec[4], row, s.Mode);
            CellText(dc, sec[5], row, s.Map);
            drawn = true;
        }
    } else {
        int idx = SelIdx();
        if (idx != -1) {
            const ServerInfo& s = Servers[idx];
            bool players = d->CtlID == IDC_LBPLAYERS;
            int n = players ? (int)s.aPlayers.size() : (int)s.aRules.size();
            if (index < n) {
                RECT sec[2];
                SectionRects(players ? hHcPlayers : hHcRules, sec, 2);
                DrawRowBase(dc, row, index, sel);
                MoveToEx(dc, w, h - 1, nullptr); LineTo(dc, 0, h - 1);
                VLine(dc, sec[0].right - 2, 0, h);
                VLine(dc, sec[1].right - 2, 0, h);
                if (players) {
                    CellText(dc, sec[0], row, s.aPlayers[index].Name);
                    CellText(dc, sec[1], row, IntToStr(s.aPlayers[index].Score));
                } else {
                    CellText(dc, sec[0], row, s.aRules[index].Rule);
                    CellText(dc, sec[1], row, s.aRules[index].Value);
                }
                drawn = true;
            }
        }
    }

    if (!drawn) FillRect(dc, &row, GetSysColorBrush(COLOR_WINDOW));
    BitBlt(d->hDC, 0, r.top, w, h, dc, 0, 0, SRCCOPY);
    if (drawn && (d->itemState & ODS_FOCUS)) DrawFocusRect(d->hDC, &r);
    SelectObject(dc, op);
    SelectObject(dc, of);
    SelectObject(dc, ob);
    DeleteObject(pen);
    DeleteObject(bm);
    DeleteDC(dc);
}

void HeaderClick(int section) {
    auto pick = [](SortMode m, SortDir firstDir) {
        if (g_sortMode == m) g_sortDir = g_sortDir == sdUp ? sdDown : sdUp;
        else { g_sortMode = m; g_sortDir = firstDir; }
    };
    switch (section) {
    case 1: pick(smHostName, sdUp); break;
    case 2: pick(smPlayers, sdDown); break;
    case 3: pick(smPing, sdUp); break;
    case 4: pick(smMode, sdUp); break;
    case 5: pick(smMap, sdUp); break;
    default: return;
    }
    UpdateServers();
}

LRESULT CALLBACK PanelProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_COMMAND: case WM_NOTIFY: case WM_DRAWITEM: case WM_CONTEXTMENU:
    case WM_CTLCOLORSTATIC: case WM_CTLCOLOREDIT: case WM_CTLCOLORBTN: case WM_CTLCOLORLISTBOX:
        return SendMessageA(g_hMain, m, w, l);
    case WM_SETCURSOR:
        if ((HWND)w == hUrl) { SetCursor(LoadCursor(nullptr, IDC_HAND)); return TRUE; }
        break;
    case WM_LBUTTONDBLCLK:
        if (h == hPnFilter || h == hPnInfo) SendMessageA(g_hMain, WM_APP_TOGGLE, 0, 0);
        return 0;
    case WM_ERASEBKGND: {
        RECT r;
        GetClientRect(h, &r);
        HBRUSH b = (HBRUSH)GetWindowLongPtrA(h, GWLP_USERDATA);
        FillRect((HDC)w, &r, b ? b : GetSysColorBrush(COLOR_BTNFACE));
        return 1;
    }
    }
    return DefWindowProcA(h, m, w, l);
}

HWND MkPanel(HWND parent, HBRUSH bg) {
    HWND h = CreateWindowExA(0, "ExPanel", "", WS_CHILD | WS_VISIBLE | WS_CLIPCHILDREN | WS_CLIPSIBLINGS,
                             0, 0, 0, 0, parent, nullptr, g_inst, nullptr);
    SetWindowLongPtrA(h, GWLP_USERDATA, (LONG_PTR)bg);
    return h;
}

LRESULT CALLBACK SplitProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    static bool drag = false;
    static POINT start;
    static int startSize;
    bool vert = GetWindowLongPtrA(h, GWLP_USERDATA) == 1;
    switch (m) {
    case WM_SETCURSOR:
        SetCursor(LoadCursor(nullptr, vert ? IDC_SIZEWE : IDC_SIZENS));
        return TRUE;
    case WM_LBUTTONDOWN:
        SetCapture(h);
        GetCursorPos(&start);
        startSize = (int)SendMessageA(g_hMain, WM_APP_SPLIT, (WPARAM)h, INT_MIN);
        drag = true;
        return 0;
    case WM_MOUSEMOVE:
        if (drag && (w & MK_LBUTTON)) {
            POINT p;
            GetCursorPos(&p);
            int d = vert ? p.x - start.x : p.y - start.y;
            SendMessageA(g_hMain, WM_APP_SPLIT, (WPARAM)h, startSize - d);
        }
        return 0;
    case WM_LBUTTONUP:
        drag = false;
        ReleaseCapture();
        return 0;
    case WM_CAPTURECHANGED:
        drag = false;
        return 0;
    case WM_ERASEBKGND:
        return 1;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC dc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        FillRect(dc, &r, GetSysColorBrush(COLOR_MENU));
        if (vert) InflateRect(&r, -1, 2);
        else InflateRect(&r, 2, -1);
        OffsetRect(&r, 1, 1);
        FrameRect(dc, &r, GetSysColorBrush(COLOR_BTNHIGHLIGHT));
        OffsetRect(&r, -2, -2);
        FrameRect(dc, &r, GetSysColorBrush(COLOR_BTNSHADOW));
        EndPaint(h, &ps);
        return 0;
    }
    }
    return DefWindowProcA(h, m, w, l);
}

static const char* TAB_NAMES[3] = { "    Favorites   ", "    Internet    ", "     Hosted    " };

static const int TAB_EDGE = 9;

struct TabPos { int start, size; };

static int TabLayout(HDC dc, int width, TabPos* pos, int& tabH) {
    HGDIOBJ of = SelectObject(dc, fArial12B);
    SIZE t;
    GetTextExtentPoint32A(dc, "T", 1, &t);
    tabH = t.cy + 4;
    int start = TAB_EDGE, n = 0;
    for (int i = 0; i < 3; i++) {
        SIZE sz;
        GetTextExtentPoint32A(dc, TAB_NAMES[i], (int)strlen(TAB_NAMES[i]), &sz);
        int s = start;
        start += sz.cx + TAB_EDGE;
        if (start > width - 5) break;
        pos[n++] = { s, (int)sz.cx };
    }
    SelectObject(dc, of);
    return n;
}

static void Poly(HDC dc, int x, std::initializer_list<POINT> pts, COLORREF pen) {
    std::vector<POINT> p(pts);
    for (auto& q : p) q.x += x;
    HPEN pn = CreatePen(PS_SOLID, 1, pen);
    HGDIOBJ o = SelectObject(dc, pn);
    Polyline(dc, p.data(), (int)p.size());
    SelectObject(dc, o);
    DeleteObject(pn);
}

static void Fill(HDC dc, int x, std::initializer_list<POINT> pts, COLORREF c) {
    std::vector<POINT> p(pts);
    for (auto& q : p) q.x += x;
    HPEN pn = CreatePen(PS_SOLID, 1, c);
    HBRUSH br = CreateSolidBrush(c);
    HGDIOBJ o1 = SelectObject(dc, pn), o2 = SelectObject(dc, br);
    Polygon(dc, p.data(), (int)p.size());
    SelectObject(dc, o1);
    SelectObject(dc, o2);
    DeleteObject(pn);
    DeleteObject(br);
}

enum EdgePart { epSelectedLeft, epUnselectedLeft, epSelectedRight, epUnselectedRight };

static void DrawEdgePart(HDC dc, int x, int tabH, EdgePart part) {
    const int E = TAB_EDGE, H = tabH - 1;
    COLORREF shadow = GetSysColor(COLOR_BTNSHADOW), face = GetSysColor(COLOR_BTNFACE);
    COLORREF frame = GetSysColor(COLOR_WINDOWFRAME), hi = GetSysColor(COLOR_BTNHIGHLIGHT);
    HRGN clip = CreateRectRgn(x, 0, x + E, tabH);
    SelectClipRgn(dc, clip);
    switch (part) {
    case epUnselectedLeft:
        Poly(dc, x, { { 0, 0 }, { E + 1, 0 } }, shadow);
        Fill(dc, x, { { 3, 1 }, { E - 1, H }, { E, H }, { E, 1 }, { 3, 1 } }, shadow);
        Poly(dc, x, { { 4, 1 }, { E + 1, 1 } }, face);
        Poly(dc, x, { { 3, 1 }, { E - 1, H }, { E, H } }, frame);
        break;
    case epSelectedLeft:
        Fill(dc, x, { { 3, 0 }, { E - 1, H }, { E, H }, { E, 0 }, { 3, 0 } }, face);
        Poly(dc, x, { { 0, 0 }, { 4, 0 } }, shadow);
        Poly(dc, x, { { 4, 1 }, { E, H + 1 } }, hi);
        Poly(dc, x, { { 3, 1 }, { E - 1, H }, { E, H } }, frame);
        break;
    case epUnselectedRight:
        Poly(dc, x, { { -1, 0 }, { E + 1, 0 } }, shadow);
        Fill(dc, x, { { E - 3, 1 }, { 1, H }, { 0, H }, { 0, 1 }, { E - 3, 1 } }, shadow);
        Poly(dc, x, { { -1, 0 }, { E + 1, 0 } }, shadow);
        Poly(dc, x, { { 0, 1 }, { E - 1, 1 } }, face);
        Poly(dc, x, { { E - 2, 1 }, { 2, H }, { -1, H } }, frame);
        break;
    case epSelectedRight:
        Fill(dc, x, { { E - 3, 1 }, { 2, H }, { 0, H }, { 0, 0 }, { E + 1, 0 } }, face);
        Poly(dc, x, { { E + 1, 0 }, { E - 3, 0 }, { E - 3, 1 }, { 1, H }, { -1, H } }, shadow);
        Poly(dc, x, { { E - 2, 1 }, { 2, H }, { -1, H } }, frame);
        break;
    }
    SelectClipRgn(dc, nullptr);
    DeleteObject(clip);
}

LRESULT CALLBACK TabsProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC pdc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        HDC dc = CreateCompatibleDC(pdc);
        TabPos pos[3];
        int tabH;
        int n = TabLayout(dc, r.right, pos, tabH);
        int bh = std::max<int>(r.bottom, tabH + 5);
        HBITMAP bm = CreateCompatibleBitmap(pdc, std::max(1L, r.right), bh);
        HGDIOBJ ob = SelectObject(dc, bm);
        RECT all = { 0, 0, r.right, bh };
        FillRect(dc, &all, GetSysColorBrush(COLOR_BTNFACE));
        COLORREF shadow = GetSysColor(COLOR_BTNSHADOW), face = GetSysColor(COLOR_BTNFACE);
        COLORREF frame = GetSysColor(COLOR_WINDOWFRAME);
        if (!IsAppThemed()) Poly(dc, 0, { { 0, 0 }, { r.right + 1, 0 } }, shadow);

        HGDIOBJ of = SelectObject(dc, fArial12B);
        SetTextColor(dc, GetSysColor(COLOR_BTNTEXT));
        for (int t = 0; t < n; t++) {
            bool first = t == 0, last = t == n - 1, sel = t == g_tab, prevSel = t - 1 == g_tab;
            int x = pos[t].start - TAB_EDGE;
            if (first) {
                DrawEdgePart(dc, x, tabH, sel ? epSelectedLeft : epUnselectedLeft);
            } else if (prevSel) {
                DrawEdgePart(dc, x, tabH, epUnselectedLeft);
                DrawEdgePart(dc, x, tabH, epSelectedRight);
            } else if (sel) {
                DrawEdgePart(dc, x, tabH, epUnselectedRight);
                DrawEdgePart(dc, x, tabH, epSelectedLeft);
            } else {
                DrawEdgePart(dc, x, tabH, epUnselectedLeft);
                DrawEdgePart(dc, x, tabH, epUnselectedRight);
            }

            RECT tr = { pos[t].start, 0, pos[t].start + pos[t].size, tabH };
            SetBkColor(dc, sel ? face : shadow);
            ExtTextOutA(dc, pos[t].start, 2, ETO_OPAQUE, &tr, nullptr, 0, nullptr);
            tr.top += 2;
            DrawTextA(dc, TAB_NAMES[t], -1, &tr, DT_CENTER | DT_NOPREFIX);

            if (last) DrawEdgePart(dc, pos[t].start + pos[t].size, tabH, sel ? epSelectedRight : epUnselectedRight);

            int s = pos[t].start, e = pos[t].start + pos[t].size;
            Poly(dc, 0, { { s, tabH - 1 }, { e, tabH - 1 } }, frame);
            if (sel) {
                Poly(dc, 0, { { s, tabH - 2 }, { e + 1, tabH - 2 } }, shadow);
            } else {
                Poly(dc, 0, { { s, 1 }, { e, 1 } }, face);
                Poly(dc, 0, { { s, 0 }, { e + 1, 0 } }, shadow);
            }
        }
        SelectObject(dc, of);

        BitBlt(pdc, 0, 0, r.right, r.bottom, dc, 0, 0, SRCCOPY);
        SelectObject(dc, ob);
        DeleteObject(bm);
        DeleteDC(dc);
        EndPaint(h, &ps);
        return 0;
    }
    case WM_ERASEBKGND:
        return 1;
    case WM_LBUTTONDOWN: {
        RECT r;
        GetClientRect(h, &r);
        HDC dc = GetDC(h);
        TabPos pos[3];
        int tabH;
        int n = TabLayout(dc, r.right, pos, tabH);
        ReleaseDC(h, dc);
        int x = GET_X_LPARAM(l), y = GET_Y_LPARAM(l);
        if (y > tabH) return 0;
        int extra = y < tabH / 2 ? TAB_EDGE / 3 : TAB_EDGE / 2;
        for (int i = 0; i < n; i++)
            if (x >= pos[i].start - extra && x <= pos[i].start + pos[i].size + extra) { SetTab(i); break; }
        return 0;
    }
    }
    return DefWindowProcA(h, m, w, l);
}

LRESULT CALLBACK ChartProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_LBUTTONDBLCLK:
        SendMessageA(g_hMain, WM_APP_TOGGLE, 0, 0);
        return 0;
    case WM_ERASEBKGND:
        return 1;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC pdc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        HDC dc = CreateCompatibleDC(pdc);
        HBITMAP bm = CreateCompatibleBitmap(pdc, std::max(1L, r.right), std::max(1L, r.bottom));
        HGDIOBJ ob = SelectObject(dc, bm);
        FillRect(dc, &r, GetSysColorBrush(COLOR_BTNFACE));

        double mx = g_pingMax > 0 ? g_pingMax : 50;
        HFONT lf = MkFont("Tahoma", 11);
        HFONT tf;
        {
            LOGFONTA lft = {};
            lft.lfHeight = -S(11);
            lft.lfEscapement = lft.lfOrientation = 900;
            lstrcpyA(lft.lfFaceName, "Arial");
            tf = CreateFontIndirectA(&lft);
        }
        HGDIOBJ of = SelectObject(dc, lf);
        TEXTMETRICA tm;
        GetTextMetricsA(dc, &tm);
        int labelH = tm.tmHeight;

        int top = r.bottom * 4 / 100, bottom = r.bottom - r.bottom * 4 / 100;
        int axisLen = (bottom - top) * 97 / 100;
        auto yOf = [&](double v) { return top + axisLen - (int)(v / mx * axisLen); };

        double step = 1;
        for (double base = 1; base < 1e7 && step / mx * axisLen < labelH * 1.3; base *= 10)
            for (double k : { 1.0, 2.0, 5.0 }) {
                step = base * k;
                if (step / mx * axisLen >= labelH * 1.3) break;
            }

        int labelW = 0;
        for (double v = 0; v <= mx + 1e-9; v += step) {
            char t[32];
            snprintf(t, sizeof(t), "%g", v);
            SIZE sz;
            GetTextExtentPoint32A(dc, t, (int)strlen(t), &sz);
            labelW = std::max<int>(labelW, sz.cx);
        }
        int tick = S(6), minorTick = S(3);
        int left = S(2) + labelH + S(4) + labelW + S(2) + tick;
        int right = r.right - r.right * 3 / 100;
        int gap = (right - left) * 2 / 100;
        left += gap;
        RECT plot = { left, top, right, bottom };
        FillRect(dc, &plot, (HBRUSH)GetStockObject(BLACK_BRUSH));
        int pw = plot.right - plot.left;
        int axisX = plot.left - gap;

        SetBkMode(dc, TRANSPARENT);
        SetTextColor(dc, GetSysColor(COLOR_BTNTEXT));
        HPEN tickPen = CreatePen(PS_SOLID, 1, RGB(128, 128, 128));
        HPEN dotPen = CreatePen(PS_DOT, 1, RGB(0x6F, 0x6F, 0x6F));
        HGDIOBJ op = SelectObject(dc, tickPen);
        SetBkColor(dc, RGB(0, 0, 0));
        for (double v = 0; v <= mx + 1e-9; v += step) {
            int y = yOf(v);
            char t[32];
            snprintf(t, sizeof(t), "%g", v);
            RECT tr = { 0, y - labelH / 2, axisX - tick - S(1), y + labelH / 2 + 1 };
            DrawTextA(dc, t, -1, &tr, DT_RIGHT | DT_SINGLELINE | DT_NOCLIP);
            SelectObject(dc, tickPen);
            MoveToEx(dc, axisX - tick, y, nullptr);
            LineTo(dc, axisX, y);
            double mv = v + step / 2;
            if (mv < mx) {
                int ym = yOf(mv);
                SelectObject(dc, dotPen);
                MoveToEx(dc, axisX - minorTick, ym, nullptr);
                LineTo(dc, axisX, ym);
                MoveToEx(dc, plot.left, ym, nullptr);
                LineTo(dc, plot.right, ym);
            }
        }
        SelectObject(dc, tf);
        SIZE tsz;
        GetTextExtentPoint32A(dc, "Ping", 4, &tsz);
        TextOutA(dc, S(2), (top + top + axisLen + tsz.cx) / 2, "Ping", 4);
        SelectObject(dc, of);

        HPEN line = CreatePen(PS_SOLID, S(2), RGB(255, 128, 0));
        SelectObject(dc, line);
        HRGN clip = CreateRectRgnIndirect(&plot);
        SelectClipRgn(dc, clip);
        for (size_t i = 0; i < g_ping.size(); i++) {
            int x = plot.left + (int)(i * pw / 60);
            int y = yOf(g_ping[i]);
            if (i == 0) MoveToEx(dc, x, y, nullptr); else LineTo(dc, x, y);
        }
        SelectClipRgn(dc, nullptr);
        DeleteObject(clip);
        SelectObject(dc, op);
        DeleteObject(line);
        DeleteObject(tickPen);
        DeleteObject(dotPen);
        DeleteObject(lf);
        DeleteObject(tf);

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

LRESULT CALLBACK LogoProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_SETCURSOR:
        SetCursor(LoadCursor(nullptr, IDC_HAND));
        return TRUE;
    case WM_LBUTTONDOWN:
        SetCapture(h);
        return 0;
    case WM_LBUTTONUP:
        if (GetCapture() == h) {
            ReleaseCapture();
            RECT r;
            GetClientRect(h, &r);
            POINT p = { GET_X_LPARAM(l), GET_Y_LPARAM(l) };
            if (PtInRect(&r, p)) SendMessageA(GetParent(h), WM_COMMAND, MAKEWPARAM(IDC_LOGO, 0), (LPARAM)h);
        }
        return 0;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC dc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        FillRect(dc, &r, GetSysColorBrush(COLOR_BTNFACE));
        BITMAP bm;
        GetObject(bmLogo, sizeof(bm), &bm);
        COLORREF key = BmpPixel(bmLogo, 0, bm.bmHeight - 1);
        int dw = S(bm.bmWidth), dh = S(bm.bmHeight);
        DrawBmp(dc, bmLogo, (r.right - dw) / 2, (r.bottom - dh) / 2, dw, dh, true, key);
        EndPaint(h, &ps);
        return 0;
    }
    }
    return DefWindowProcA(h, m, w, l);
}
