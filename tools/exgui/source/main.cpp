#include "exgui.h"

static const char* MAIN_CAPTION = "San Andreas Multiplayer 0.3.DL";

HIMAGELIST LoadImageList() {
    HIMAGELIST il = ImageList_Create(S(16), S(16), ILC_COLOR32 | ILC_MASK, IC_COUNT, 0);
    for (int i = 0; i < IC_COUNT; i++) {
        HICON ic = (HICON)LoadImageA(g_inst, MAKEINTRESOURCEA(IDI_SETTINGS + i), IMAGE_ICON, S(16), S(16), 0);
        ImageList_AddIcon(il, ic);
        DestroyIcon(ic);
    }
    return il;
}

HMENU BuildMainMenu() {
    HMENU mm = CreateMenu();
    HMENU f = CreatePopupMenu();
    AddItem(f, ID_IMPORT, "Import Favorites List", IC_IMPORT);
    AddItem(f, ID_EXPORT, "Export Favorites List", IC_EXPORT);
    Sep(f);
    AddItem(f, ID_EXIT, "Exit", IC_EXIT);
    AddSub(mm, f, "File");

    g_viewMenu = CreatePopupMenu();
    AddItem(g_viewMenu, ID_VIEW_FILTER, "Filter / Server Info", -1);
    Sep(g_viewMenu);
    AddItem(g_viewMenu, ID_VIEW_STATUS, "Status Bar", -1);
    AddSub(mm, g_viewMenu, "View");

    HMENU s = CreatePopupMenu();
    AddItem(s, ID_CONNECT, "Connect", IC_CONNECT);
    Sep(s);
    AddItem(s, ID_ADDSERVER, "Add Server", IC_ADD_SERVER);
    AddItem(s, ID_DELETESERVER, "Delete Server", IC_DELETE_SERVER);
    AddItem(s, ID_REFRESHSERVER, "Refresh Server", IC_REFRESH);
    Sep(s);
    AddItem(s, ID_MASTERUPDATE, "Master Server Update", IC_MASTER_UPDATE);
    Sep(s);
    AddItem(s, ID_COPYINFO, "Copy Server Info", IC_COPY_INFO);
    AddItem(s, ID_PROPERTIES, "Server Properties", IC_PROPERTIES);
    AddSub(mm, s, "Servers");

    HMENU t = CreatePopupMenu();
    AddItem(t, ID_RCON, "Remote Console", IC_CONSOLE);
    Sep(t);
    AddItem(t, ID_SETTINGS, "Settings", IC_SETTINGS);
    AddSub(mm, t, "Tools");

    HMENU h = CreatePopupMenu();
    AddItem(h, ID_HELPTOPICS, "Help Topics", IC_HELP);
    Sep(h);
    AddItem(h, ID_SAMPCOM, "SA-MP.com", IC_WEBSITE);
    Sep(h);
    AddItem(h, ID_ABOUT, "About", IC_ABOUT);
    AddSub(mm, h, "Help");
    return mm;
}

void ShowServersPopup(LPARAM l) {
    if (SelIdx() == -1) return;
    HMENU pm = CreatePopupMenu();
    AddItem(pm, ID_CONNECT, "Connect", IC_CONNECT);
    Sep(pm);
    AddItem(pm, ID_ADDTOFAV, "Add to Favorites", IC_ADD_SERVER);
    if (g_tab == 0) AddItem(pm, ID_DELETESERVER, "Delete Server", IC_DELETE_SERVER);
    AddItem(pm, ID_REFRESHSERVER, "Refresh Server", IC_REFRESH);
    Sep(pm);
    AddItem(pm, ID_COPYINFO, "Copy Server Info", IC_COPY_INFO);
    AddItem(pm, ID_PROPERTIES, "Server Properties", IC_PROPERTIES);
    Sep(pm);
    AddItem(pm, ID_RCON, "Remote Console", IC_CONSOLE);
    POINT p = { GET_X_LPARAM(l), GET_Y_LPARAM(l) };
    if (p.x == -1 && p.y == -1) {
        RECT r = {};
        SendMessageA(hLbServers, LB_GETITEMRECT, LbSel(hLbServers), (LPARAM)&r);
        p = { r.left + S(20), r.bottom };
        ClientToScreen(hLbServers, &p);
    }
    TrackPopupMenu(pm, TPM_RIGHTBUTTON, p.x, p.y, 0, g_hMain, nullptr);
    DestroyMenu(pm);
}

void ToggleFilterServerInfo() {
    Filtered = !Filtered;
    if (!Filtered) {
        SetText(hGbInfo, " Server Info ");
    } else {
        int idx = SelIdx();
        if (idx != -1) SetText(hGbInfo, " Server Info: " + Servers[idx].HostName + " ");
    }
    Layout();
    UpdateServers();
}

void Layout() {
    RECT rc;
    GetClientRect(g_hMain, &rc);
    int W = rc.right, H = rc.bottom;
    int y = H;
    if (IsWindowVisible(hStatus)) {
        y -= S(21);
        Move(hStatus, 0, y, W, S(21));
    }
    y -= S(21);
    Move(hTabs, 0, y, W, S(21));
    int bh = Filtered ? S(100) : S(16);
    y -= bh;
    Move(hPnBreak, 0, y, W, bh);

    int fw = S(241), iw = W - fw + 1;
    Move(hPnFilter, 0, 0, fw, bh);
    Move(hGbFilter, 0, 0, fw, bh);
    Move(hPnInfo, W - iw, 0, iw, bh);
    Move(hGbInfo, 0, 0, iw, bh);
    int cw = iw - S(272);
    Move(hChart, S(264), S(17), cw, S(73));
    ShowWindow(hChart, cw > S(50) ? SW_SHOW : SW_HIDE);

    int top = S(29), mh = std::max(y - top, 0);
    int rw = std::max(0, std::min(g_rightW, W - S(10)));
    int mw = W - rw - S(10);
    Move(hPnMain, 0, top, mw, mh);
    Move(hHcServers, 0, 0, mw, S(17));
    Move(hLbServers, 0, S(17), mw, mh - S(17));
    Move(hSpRight, mw, top, S(10), mh);
    Move(hPnRight, mw + S(10), top, rw, mh);

    int rh = std::max(0, std::min(g_rulesH, mh - S(10)));
    int ph = mh - S(10) - rh;
    Move(hPnPlayers, 0, 0, rw, ph);
    Move(hHcPlayers, 0, 0, rw, S(17));
    Move(hLbPlayers, 0, S(17), rw, ph - S(17));
    Move(hSplit1, 0, ph, rw, S(10));
    Move(hPnRules, 0, ph + S(10), rw, rh);
    Move(hHcRules, 0, 0, rw, S(17));
    Move(hLbRules, 0, S(17), rw, rh - S(17) - S(18));
    Move(hUrl, 0, rh - S(18), rw, S(18));

    Move(hLogo, W - S(57), 2, S(57), S(26));
    RedrawWindow(g_hMain, nullptr, nullptr, RDW_ERASE | RDW_INVALIDATE | RDW_ALLCHILDREN);
}

HWND MkHeader(HWND parent, int id, DWORD extra, const std::vector<std::pair<const char*, int>>& cols) {
    HWND h = CreateWindowExA(0, WC_HEADERA, "", WS_CHILD | WS_VISIBLE | HDS_HORZ | HDS_FULLDRAG | extra,
                             0, 0, 0, 0, parent, (HMENU)(INT_PTR)id, g_inst, nullptr);
    SendMessageA(h, WM_SETFONT, (WPARAM)fArial11, FALSE);
    for (size_t i = 0; i < cols.size(); i++) {
        HDITEMA it = {};
        it.mask = HDI_TEXT | HDI_WIDTH | HDI_FORMAT;
        it.pszText = (LPSTR)cols[i].first;
        it.cxy = S(cols[i].second);
        it.fmt = HDF_LEFT | HDF_STRING;
        SendMessageA(h, HDM_INSERTITEMA, i, (LPARAM)&it);
    }
    return h;
}

HWND MkList(HWND parent, int id) {
    HWND h = CreateWindowExA(0, "LISTBOX", "", WS_CHILD | WS_VISIBLE | WS_VSCROLL | LBS_OWNERDRAWFIXED | LBS_NODATA |
                             LBS_NOINTEGRALHEIGHT | LBS_NOTIFY, 0, 0, 0, 0, parent, (HMENU)(INT_PTR)id, g_inst, nullptr);
    SendMessageA(h, WM_SETFONT, (WPARAM)fTahoma11, FALSE);
    SendMessageA(h, LB_SETITEMHEIGHT, 0, S(19));
    return h;
}

static LRESULT CALLBACK ServersHeaderProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
    if (m == WM_LBUTTONDOWN || m == WM_LBUTTONDBLCLK) {
        HDHITTESTINFO ht = {};
        ht.pt = { GET_X_LPARAM(l), GET_Y_LPARAM(l) };
        SendMessageA(h, HDM_HITTEST, 0, (LPARAM)&ht);
        if ((ht.flags & HHT_ONHEADER) && ht.iItem == 0) return 0;
    }
    return DefSubclassProc(h, m, w, l);
}

void CreateMainControls(HWND w) {
    hTb = CreateWindowExA(0, TOOLBARCLASSNAMEA, "", WS_CHILD | WS_VISIBLE | TBSTYLE_FLAT | TBSTYLE_TOOLTIPS |
                          CCS_NORESIZE | CCS_NODIVIDER | CCS_NOPARENTALIGN, 0, 0, S(280), S(28), w,
                          (HMENU)IDC_TOOLBAR, g_inst, nullptr);
    SendMessageA(hTb, TB_BUTTONSTRUCTSIZE, sizeof(TBBUTTON), 0);
    SendMessageA(hTb, TB_SETIMAGELIST, 0, (LPARAM)g_il);
    struct { int img, id; } btns[] = {
        { IC_CONNECT, ID_CONNECT }, { -1, 0 }, { IC_ADD_SERVER, ID_ADDSERVER }, { IC_DELETE_SERVER, ID_DELETESERVER }, { IC_REFRESH, ID_REFRESHSERVER }, { -1, 0 },
        { IC_MASTER_UPDATE, ID_MASTERUPDATE }, { -1, 0 }, { IC_COPY_INFO, ID_COPYINFO }, { IC_PROPERTIES, ID_PROPERTIES }, { -1, 0 },
        { IC_CONSOLE, ID_RCON }, { IC_SETTINGS, ID_SETTINGS }, { -1, 0 }, { IC_HELP, ID_HELPTOPICS }, { IC_ABOUT, ID_ABOUT },
    };
    std::vector<TBBUTTON> tb;
    for (auto& b : btns) {
        TBBUTTON t = {};
        if (b.img < 0) { t.iBitmap = S(8); t.fsStyle = BTNS_SEP; }
        else { t.iBitmap = b.img; t.idCommand = b.id; t.fsState = TBSTATE_ENABLED; t.fsStyle = BTNS_BUTTON; }
        tb.push_back(t);
    }
    SendMessageA(hTb, TB_ADDBUTTONSA, tb.size(), (LPARAM)tb.data());
    SendMessageA(hTb, TB_SETBUTTONSIZE, 0, MAKELONG(S(23), S(24)));
    RECT br = {};
    SendMessageA(hTb, TB_GETITEMRECT, tb.size() - 1, (LPARAM)&br);
    int x0 = S(293);
    MoveWindow(hTb, 0, 2, std::max<int>(br.right, x0), S(28) - 2, FALSE);

    hLblName = CreateWindowExA(0, "STATIC", "   Name: ", WS_CHILD | WS_VISIBLE | SS_LEFT | SS_CENTERIMAGE,
                               x0, 2, S(50), S(24), w, nullptr, g_inst, nullptr);
    SendMessageA(hLblName, WM_SETFONT, (WPARAM)fArial11, FALSE);
    hEdName = CreateWindowExA(WS_EX_CLIENTEDGE, "EDIT", "", WS_CHILD | WS_VISIBLE | WS_TABSTOP | ES_AUTOHSCROLL,
                              x0 + S(50), 2, S(160), S(24), w, (HMENU)IDC_NAME, g_inst, nullptr);
    SendMessageA(hEdName, WM_SETFONT, (WPARAM)fArial13, FALSE);
    SendMessageA(hEdName, EM_LIMITTEXT, 30, 0);
    hLogo = CreateWindowExA(0, "ExLogo", "", WS_CHILD | WS_VISIBLE, 0, 0, 0, 0, w, (HMENU)IDC_LOGO, g_inst, nullptr);

    hPnMain = MkPanel(w, CreateSolidBrush(RGB(0x47, 0x48, 0x4B)));
    hHcServers = MkHeader(hPnMain, IDC_HCSERVERS, HDS_BUTTONS,
                          { { "", 28 }, { "HostName", 250 }, { "Players", 60 }, { "Ping", 40 }, { "Mode", 120 }, { "Language", 90 } });
    SendMessageA(hHcServers, HDM_SETIMAGELIST, 0, (LPARAM)g_il);
    {
        HDITEMA it = {};
        it.mask = HDI_FORMAT | HDI_IMAGE;
        it.fmt = HDF_LEFT | HDF_IMAGE;
        it.iImage = IC_PADLOCK;
        SendMessageA(hHcServers, HDM_SETITEMA, 0, (LPARAM)&it);
    }
    SetWindowSubclass(hHcServers, ServersHeaderProc, 4, 0);
    hLbServers = MkList(hPnMain, IDC_LBSERVERS);
    SetWindowLongPtrA(hLbServers, GWL_STYLE, GetWindowLongPtrA(hLbServers, GWL_STYLE) | WS_TABSTOP);

    hSpRight = CreateWindowExA(0, "ExSplit", "", WS_CHILD | WS_VISIBLE, 0, 0, 0, 0, w, nullptr, g_inst, nullptr);
    SetWindowLongPtrA(hSpRight, GWLP_USERDATA, 1);

    hPnRight = MkPanel(w, CreateSolidBrush(RGB(0x47, 0x48, 0x4B)));
    hPnPlayers = MkPanel(hPnRight);
    hHcPlayers = MkHeader(hPnPlayers, IDC_HCPLAYERS, HDS_FLAT, { { "Player", 140 }, { "Score", 60 } });
    hLbPlayers = MkList(hPnPlayers, IDC_LBPLAYERS);
    hSplit1 = CreateWindowExA(0, "ExSplit", "", WS_CHILD | WS_VISIBLE, 0, 0, 0, 0, hPnRight, nullptr, g_inst, nullptr);
    hPnRules = MkPanel(hPnRight);
    hHcRules = MkHeader(hPnRules, IDC_HCRULES, HDS_FLAT, { { "Rule", 120 }, { "Value", 100 } });
    hLbRules = MkList(hPnRules, IDC_LBRULES);
    hUrl = CreateWindowExA(0, "STATIC", "", WS_CHILD | WS_VISIBLE | SS_CENTER | SS_CENTERIMAGE | SS_NOTIFY,
                           0, 0, 0, 0, hPnRules, (HMENU)IDC_URL, g_inst, nullptr);
    SendMessageA(hUrl, WM_SETFONT, (WPARAM)fUrl, FALSE);

    hPnBreak = MkPanel(w);
    hPnFilter = MkPanel(hPnBreak);
    SetWindowLongPtrA(hPnFilter, GWL_STYLE, GetWindowLongPtrA(hPnFilter, GWL_STYLE) & ~WS_CLIPCHILDREN);
    hGbFilter = Ctl(hPnFilter, "BUTTON", " Filter ", BS_GROUPBOX, 0, 0, 241, 100, 0, fArial11);
    hLblMode = Lbl(hPnFilter, "Mode:", 8, 16, 30, 13, fSans11);
    hEdMode = Ctl(hPnFilter, "EDIT", "", ES_AUTOHSCROLL, 8, 32, 121, 15, IDC_FMODE, fArial11);
    hLblMap = Lbl(hPnFilter, "Language:", 8, 56, 51, 13, fSans11);
    hEdMap = Ctl(hPnFilter, "EDIT", "", ES_AUTOHSCROLL, 8, 72, 121, 15, IDC_FMAP, fArial11);
    MakeFlatEdit(hEdMode);
    MakeFlatEdit(hEdMap);
    hCbFull = Ctl(hPnFilter, "BUTTON", "Not Full", BS_AUTOCHECKBOX | BS_FLAT, 136, 32, 97, 17, IDC_FFULL, fArial11);
    hCbEmpty = Ctl(hPnFilter, "BUTTON", "Not Empty", BS_AUTOCHECKBOX | BS_FLAT, 136, 52, 97, 17, IDC_FEMPTY, fArial11);
    hCbPass = Ctl(hPnFilter, "BUTTON", "No Password", BS_AUTOCHECKBOX | BS_FLAT, 136, 72, 97, 17, IDC_FPASS, fArial11);
    SetWindowSubclass(hEdMode, DblToggleProc, 2, 0);
    SetWindowSubclass(hEdMap, DblToggleProc, 2, 0);

    hPnInfo = MkPanel(hPnBreak);
    SetWindowLongPtrA(hPnInfo, GWL_STYLE, GetWindowLongPtrA(hPnInfo, GWL_STYLE) & ~WS_CLIPCHILDREN);
    hGbInfo = Ctl(hPnInfo, "BUTTON", " Server Info ", BS_GROUPBOX, 0, 0, 485, 100, 0, fArial11);
    const char* caps[] = { "Address:", "Players:", "Ping:", "Mode:", "Language:" };
    const int capW[] = { 51, 44, 27, 34, 57 };
    for (int i = 0; i < 5; i++)
        Lbl(hPnInfo, caps[i], 8, 16 + i * 16, capW[i], 14, fArial11B, DT_LEFT, IDC_INFOLABEL, SS_NOTIFY);
    hEdSIAddr = Ctl(hPnInfo, "EDIT", "- - -", ES_READONLY | ES_AUTOHSCROLL, 72, 16, 175, 14, IDC_SIADDR, fArial11);
    SetWindowSubclass(hEdSIAddr, CopyEditProc, 1, 0);
    hSIPlayers = Lbl(hPnInfo, "- - -", 72, 32, 175, 13, fArial11, DT_LEFT, IDC_INFOLABEL, SS_NOTIFY);
    hSIPing = Lbl(hPnInfo, "- - -", 72, 47, 175, 13, fArial11, DT_LEFT, IDC_INFOLABEL, SS_NOTIFY);
    hSIMode = Lbl(hPnInfo, "- - -", 72, 64, 175, 13, fArial11, DT_LEFT, IDC_INFOLABEL, SS_NOTIFY);
    hSIMap = Lbl(hPnInfo, "- - -", 72, 80, 175, 13, fArial11, DT_LEFT, IDC_INFOLABEL, SS_NOTIFY);
    hChart = CreateWindowExA(0, "ExChart", "", WS_CHILD | WS_VISIBLE, 0, 0, 0, 0, hPnInfo, nullptr, g_inst, nullptr);

    hTabs = CreateWindowExA(0, "ExTabs", "", WS_CHILD | WS_VISIBLE, 0, 0, 0, 0, w, nullptr, g_inst, nullptr);
    hStatus = CreateWindowExA(0, STATUSCLASSNAMEA, "", WS_CHILD | WS_VISIBLE | CCS_TOP | CCS_NOPARENTALIGN | CCS_NORESIZE,
                              0, 0, 0, 0, w, (HMENU)IDC_STATUS, g_inst, nullptr);
    SendMessageA(hStatus, WM_SETFONT, (WPARAM)fArial11, FALSE);
    SendMessageA(hStatus, SB_SIMPLE, TRUE, 0);
    SendMessageA(hStatus, SB_SETTEXTA, SB_SIMPLEID, (LPARAM)"Client Loaded.");
}

static const char* TipFor(int id) {
    switch (id) {
    case ID_CONNECT: return "Connect";
    case ID_ADDSERVER: return "Add Server";
    case ID_DELETESERVER: return "Delete Server";
    case ID_REFRESHSERVER: return "Refresh Server";
    case ID_MASTERUPDATE: return "Master Server Update";
    case ID_COPYINFO: return "Copy Server Info";
    case ID_PROPERTIES: return "Server Properties";
    case ID_RCON: return "Remote Console";
    case ID_SETTINGS: return "Settings";
    case ID_HELPTOPICS: return "Help";
    case ID_ABOUT: return "About";
    }
    return nullptr;
}

bool IsInfoArea(HWND h) {
    while (h) {
        if (h == hPnInfo) return true;
        h = GetParent(h);
    }
    return false;
}

void OnCommand(int id, int code, HWND ctl) {
    switch (id) {
    case ID_CONNECT: ConnectClick(); return;
    case ID_ADDSERVER: case ID_ADDTOFAV: AddServerClick(); return;
    case ID_DELETESERVER: DeleteServerClick(); return;
    case ID_REFRESHSERVER: RefreshServerClick(); return;
    case ID_MASTERUPDATE: MasterServerUpdateClick(); return;
    case ID_COPYINFO: CopyServerInfoClick(); return;
    case ID_PROPERTIES: ServerPropertiesClick(); return;
    case ID_RCON: RemoteConsoleClick(); return;
    case ID_SETTINGS: SettingsClick(); return;
    case ID_HELPTOPICS: ShellExecuteA(g_hMain, "open", "http://wiki.sa-mp.com/", nullptr, nullptr, SW_SHOWNORMAL); return;
    case ID_SAMPCOM: ShellExecuteA(g_hMain, "open", "http://www.sa-mp.com/", nullptr, nullptr, SW_SHOWNORMAL); return;
    case ID_ABOUT: case IDC_LOGO: AboutClick(); return;
    case ID_IMPORT: ImportFavoritesClick(); return;
    case ID_EXPORT: ExportFavoritesClick(); return;
    case ID_EXIT: DestroyWindow(g_hMain); return;
    case ID_VIEW_FILTER: ToggleFilterServerInfo(); return;
    case ID_VIEW_STATUS:
        ShowWindow(hStatus, IsWindowVisible(hStatus) ? SW_HIDE : SW_SHOW);
        Layout();
        return;
    case IDC_FMODE: case IDC_FMAP:
        if (code == EN_CHANGE) UpdateServers();
        return;
    case IDC_FFULL: case IDC_FEMPTY: case IDC_FPASS:
        if (code == BN_CLICKED) UpdateServers();
        return;
    case IDC_LBSERVERS:
        if (code == LBN_SELCHANGE) lbServersClick();
        else if (code == LBN_DBLCLK) ServerPropertiesClick();
        return;
    case IDC_LBPLAYERS: case IDC_LBRULES:
        if (code == LBN_KILLFOCUS) SendMessageA(ctl, LB_SETCURSEL, (WPARAM)-1, 0);
        return;
    case IDC_URL:
        if (code == STN_CLICKED) {
            string u = GetText(hUrl);
            if (u.find("://") == string::npos) u = "http://" + u;
            ShellExecuteA(nullptr, "open", u.c_str(), "", "", SW_SHOWNORMAL);
        }
        return;
    case IDC_INFOLABEL:
        if (code == STN_DBLCLK) ToggleFilterServerInfo();
        return;
    }
}

LRESULT OnNotify(NMHDR* n) {
    switch (n->code) {
    case HDN_ITEMCHANGINGA: case HDN_ITEMCHANGINGW: {
        NMHEADERA* h = (NMHEADERA*)n;
        if (h->pitem && (h->pitem->mask & HDI_WIDTH)) {
            bool fixed = n->hwndFrom == hHcServers && h->iItem == 0;
            int mn = fixed ? S(28) : S(30), mx = fixed ? S(28) : INT_MAX;
            if (h->pitem->cxy < mn || h->pitem->cxy > mx) return TRUE;
        }
        return FALSE;
    }
    case HDN_ITEMCHANGEDA: case HDN_ITEMCHANGEDW:
        if (n->hwndFrom == hHcServers) InvalidateRect(hLbServers, nullptr, FALSE);
        else if (n->hwndFrom == hHcPlayers) InvalidateRect(hLbPlayers, nullptr, FALSE);
        else if (n->hwndFrom == hHcRules) InvalidateRect(hLbRules, nullptr, FALSE);
        return 0;
    case HDN_ITEMCLICKA: case HDN_ITEMCLICKW:
        if (n->hwndFrom == hHcServers) HeaderClick(((NMHEADERA*)n)->iItem);
        return 0;
    case TTN_GETDISPINFOA: {
        NMTTDISPINFOA* t = (NMTTDISPINFOA*)n;
        const char* tip = TipFor((int)n->idFrom);
        if (tip) t->lpszText = (LPSTR)tip;
        return 0;
    }
    case TTN_GETDISPINFOW: {
        NMTTDISPINFOW* t = (NMTTDISPINFOW*)n;
        const char* tip = TipFor((int)n->idFrom);
        if (tip) MultiByteToWideChar(CP_ACP, 0, tip, -1, t->szText, 80);
        return 0;
    }
    }
    return 0;
}

void OnTimer(UINT_PTR id) {
    switch (id) {
    case T_PING: {
        int idx = SelIdx();
        if (idx == -1 || GetForegroundWindow() != g_hMain) return;
        bool pingOnly;
        if (PingCounter == 5) { PingCounter = 0; pingOnly = false; }
        else { PingCounter++; pingOnly = true; }
        if (pingOnly) QueryServerInfo(QueryKey(Servers[idx]), true, false, false, false);
        else QueryServerInfo(QueryKey(Servers[idx]), true, true, true, true);
        return;
    }
    case T_QUEUE:
        if (!QueryQueue.empty()) {
            string s = QueryQueue.front();
            QueryQueue.pop_front();
            QueryServerInfo(s, false, true, false, false);
        }
        return;
    case T_LIST:
        if (!QueryQueue.empty()) UpdateServers();
        InvalidateRect(hLbPlayers, nullptr, FALSE);
        InvalidateRect(hLbRules, nullptr, FALSE);
        return;
    }
}

static void SaveState() {
    RegWrite("PlayerName", GetText(hEdName));
    if (g_tab == 0 && FavoritesChanged) {
        ExportFavorites(UserData(), true);
        FavoritesChanged = false;
    }
}

LRESULT CALLBACK MainProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_CREATE:
        g_hMain = h;
        CreateMainControls(h);
        return 0;
    case WM_SIZE:
        if (hTabs) Layout();
        return 0;
    case WM_GETMINMAXINFO: {
        MINMAXINFO* mi = (MINMAXINFO*)l;
        mi->ptMinTrackSize = { S(525), S(420) };
        return 0;
    }
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC dc = BeginPaint(h, &ps);
        RECT r;
        GetClientRect(h, &r);
        RECT top = { 0, 0, r.right, S(28) };
        DrawEdge(dc, &top, EDGE_ETCHED, BF_TOP);
        RECT line = { 0, S(28), r.right, S(28) + 1 };
        FillRect(dc, &line, (HBRUSH)GetStockObject(BLACK_BRUSH));
        RECT e1 = { S(504), S(2), S(504) + 2, S(24) };
        DrawEdge(dc, &e1, EDGE_ETCHED, BF_LEFT);
        RECT e2 = { r.right - S(57) - S(5), S(2), r.right - S(57) - S(3), S(24) };
        DrawEdge(dc, &e2, EDGE_ETCHED, BF_LEFT);
        EndPaint(h, &ps);
        return 0;
    }
    case WM_COMMAND:
        OnCommand(LOWORD(w), HIWORD(w), (HWND)l);
        return 0;
    case WM_NOTIFY:
        return OnNotify((NMHDR*)l);
    case WM_MEASUREITEM:
        if (MeasureMenuItem((MEASUREITEMSTRUCT*)l)) return TRUE;
        break;
    case WM_DRAWITEM:
        if (!DrawMenuItem((DRAWITEMSTRUCT*)l) && !DrawLabelItem((DRAWITEMSTRUCT*)l)) OnDrawItem((DRAWITEMSTRUCT*)l);
        return TRUE;
    case WM_CONTEXTMENU: {
        HWND src = (HWND)w;
        if (src == hLbServers || (IsInfoArea(src) && src != hEdSIAddr)) ShowServersPopup(l);
        return 0;
    }
    case WM_CTLCOLORBTN:
        return (LRESULT)GetSysColorBrush(COLOR_BTNFACE);
    case WM_CTLCOLORSTATIC: {
        HDC dc = (HDC)w;
        HWND c = (HWND)l;
        if (c == hUrl) {
            SetTextColor(dc, RGB(0, 0, 255));
            SetBkColor(dc, GetSysColor(COLOR_WINDOW));
            return (LRESULT)GetSysColorBrush(COLOR_WINDOW);
        }
        SetTextColor(dc, GetSysColor(COLOR_BTNTEXT));
        SetBkColor(dc, GetSysColor(COLOR_BTNFACE));
        return (LRESULT)GetSysColorBrush(COLOR_BTNFACE);
    }
    case WM_INITMENUPOPUP:
        if ((HMENU)w == g_viewMenu) {
            CheckMenuItem(g_viewMenu, ID_VIEW_FILTER, MF_BYCOMMAND | (Filtered ? MF_CHECKED : MF_UNCHECKED));
            CheckMenuItem(g_viewMenu, ID_VIEW_STATUS, MF_BYCOMMAND | (IsWindowVisible(hStatus) ? MF_CHECKED : MF_UNCHECKED));
        }
        return 0;
    case WM_TIMER:
        OnTimer(w);
        return 0;
    case WM_RECV:
        OnRecv();
        return 0;
    case WM_APP_TOGGLE:
        ToggleFilterServerInfo();
        return 0;
    case WM_APP_SPLIT: {
        int d = (int)l;
        RECT rc;
        GetClientRect(h, &rc);
        bool vert = (HWND)w == hSpRight;
        RECT pr;
        GetClientRect(hPnRight, &pr);
        int& size = vert ? g_rightW : g_rulesH;
        if (d == INT_MIN) return size;
        int mx = (vert ? (int)rc.right : (int)pr.bottom) - S(10) - S(30);
        int n = d;
        if (n < S(30)) n = S(30);
        else if (n > mx) n = mx;
        if (n <= S(30)) n = 0;
        if (n != size) { size = n; Layout(); UpdateWindow(h); }
        return size;
    }
    case WM_APP_SAVESTATE:
        SaveState();
        return 0;
    case WM_DESTROY:
        SaveState();
        closesocket(QuerySocket);
        WSACleanup();
        PostQuitMessage(0);
        return 0;
    }
    return DefWindowProcA(h, m, w, l);
}

bool CheckAnotherInstance() {
    static bool checked = false;
    if (checked) return true;
    CreateMutexA(nullptr, TRUE, "kyeman and spookie woz 'ere, innit.");
    if (GetLastError() == ERROR_ALREADY_EXISTS) {
        MessageBoxA(nullptr, "SA:MP is already running.\n\nYou can only run one instance at a time.", "SA:MP Error", MB_ICONERROR);
        ExitProcess(0);
    }
    checked = true;
    return true;
}

void FormCreate() {
    string v;
    if (RegRead(HKEY_CURRENT_USER, REG_KEY, "gta_sa_exe", v)) gta_sa_exe = v;
    else GetGTAExe(g_hMain);
    if (RegRead(HKEY_CURRENT_USER, REG_KEY, "model_cache", v)) model_cache = v;
    if (RegRead(HKEY_CURRENT_USER, REG_KEY, "artwork_proxy", v)) artwork_proxy = v;
    if (RegRead(HKEY_CURRENT_USER, REG_KEY, "PlayerName", v)) SetWindowTextA(hEdName, v.c_str());

    WSADATA wsa;
    WSAStartup(MAKEWORD(2, 2), &wsa);
    QuerySocket = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    sockaddr_in sin = {};
    sin.sin_family = AF_INET;
    sin.sin_addr.s_addr = INADDR_ANY;
    bind(QuerySocket, (sockaddr*)&sin, sizeof(sin));
    BOOL connReset = FALSE;
    DWORD got = 0;
    // otherwise an ICMP "port unreachable" makes the next recvfrom fail with WSAECONNRESET
    WSAIoctl(QuerySocket, SIO_UDP_CONNRESET, &connReset, sizeof(connReset), nullptr, 0, &got, nullptr, nullptr);
    WSAAsyncSelect(QuerySocket, g_hMain, WM_RECV, FD_READ);

    SetTimer(g_hMain, T_PING, 1500, nullptr);
    SetTimer(g_hMain, T_QUEUE, 100, nullptr);
    SetTimer(g_hMain, T_LIST, 200, nullptr);

    SetupUserFilesFolder(GetUserFilesPath());
    SetupUserFilesFolder(GetUserFilesPath() + "cache");

    if (FileExists(UserData())) ImportFavorites(UserData(), false);

    g_tab = 0;
    TabsChange(0);
    lbServersClick();
    UpdateServers();
}

bool HandleCommandLine() {
    if (__argc < 2) return true;
    string full = __argv[1];
    string pass = __argc > 2 ? __argv[2] : "";
    string addr, port;
    if (full.compare(0, 7, "samp://") == 0) {
        for (size_t at; (at = Lower(full).find("samp://")) != string::npos;) full.erase(at, 7);
        full.erase(std::remove(full.begin(), full.end(), '/'), full.end());
        size_t c = full.find(':');
        if (c != string::npos) {
            addr = full.substr(0, c);
            port = IntToStr(StrToIntDef(full.substr(c + 1), 7777));
        } else {
            addr = full;
            port = "7777";
        }
        switch (WebRunDialog("Do you want to add " + addr + ":" + port + " to your favorites \r\nor play on this server now?")) {
        case IDOK:
            ServerConnect(addr, port, pass);
            return false;
        case IDYES: {
            if (!CheckAnotherInstance()) return false;
            string ns = addr + ":" + port;
            if (InputQuery("Add Server", "Enter new server HOST:PORT...", ns) && !ns.empty()) AddServer(ns);
            return true;
        }
        }
        return true;
    }
    size_t c = full.find(':');
    if (c != string::npos) {
        addr = full.substr(0, c);
        port = IntToStr(StrToIntDef(full.substr(c + 1, 5), 7777));
    } else {
        addr = full;
        port = "7777";
    }
    ServerConnect(addr, port, pass);
    return false;
}

void RegisterClasses() {
    WNDCLASSEXA wc = { sizeof(wc) };
    wc.hInstance = g_inst;
    wc.hCursor = LoadCursor(nullptr, IDC_ARROW);

    wc.lpfnWndProc = MainProc;
    wc.hbrBackground = (HBRUSH)(COLOR_BTNFACE + 1);
    wc.hIcon = LoadIconA(g_inst, MAKEINTRESOURCEA(IDI_MAIN));
    wc.lpszClassName = "SAMPMainWnd";
    RegisterClassExA(&wc);

    wc.hIcon = nullptr;
    wc.lpfnWndProc = FormProc;
    wc.lpszClassName = "ExForm";
    RegisterClassExA(&wc);

    wc.hbrBackground = nullptr;
    wc.style = CS_DBLCLKS;
    wc.lpfnWndProc = PanelProc;
    wc.lpszClassName = "ExPanel";
    RegisterClassExA(&wc);

    wc.style = CS_DBLCLKS | CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = ChartProc;
    wc.lpszClassName = "ExChart";
    RegisterClassExA(&wc);

    wc.style = 0;
    wc.lpfnWndProc = SplitProc;
    wc.lpszClassName = "ExSplit";
    RegisterClassExA(&wc);

    wc.style = CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = TabsProc;
    wc.lpszClassName = "ExTabs";
    RegisterClassExA(&wc);

    wc.lpfnWndProc = LogoProc;
    wc.lpszClassName = "ExLogo";
    RegisterClassExA(&wc);
}

int WINAPI WinMain(HINSTANCE inst, HINSTANCE, LPSTR, int show) {
    g_inst = inst;
    HDC sdc = GetDC(nullptr);
    g_dpi = GetDeviceCaps(sdc, LOGPIXELSY);
    ReleaseDC(nullptr, sdc);

    INITCOMMONCONTROLSEX icc = { sizeof(icc), ICC_BAR_CLASSES | ICC_STANDARD_CLASSES | ICC_WIN95_CLASSES };
    InitCommonControlsEx(&icc);
    CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
    timeBeginPeriod(1);

    fArial11 = MkFont("Arial", 11);
    fArial11B = MkFont("Arial", 11, true);
    fArial12B = MkFont("Arial", 12, true);
    fArial13 = MkFont("Arial", 13);
    fArial13B = MkFont("Arial", 13, true);
    fTahoma11 = MkFont("Tahoma", 11);
    fUrl = MkFont("Tahoma", 11, false, true, true);
    fSans11 = MkFont("MS Sans Serif", 11);
    fVerdana11 = MkFont("Verdana", 11);

    g_il = LoadImageList();
    bmPadlock = LoadBitmapA(inst, MAKEINTRESOURCEA(IDB_PADLOCK));
    bmPadlocked = LoadBitmapA(inst, MAKEINTRESOURCEA(IDB_PADLOCKED));
    bmLogo = LoadBitmapA(inst, MAKEINTRESOURCEA(IDB_LOGO));
    bmBrowse = LoadBitmapA(inst, MAKEINTRESOURCEA(IDB_BROWSE));

    RegisterClasses();
    g_rightW = S(220);
    g_rulesH = S(150);
    g_menu = BuildMainMenu();

    int ww = S(840), wh = S(600);
    RECT wa;
    SystemParametersInfoA(SPI_GETWORKAREA, 0, &wa, 0);
    HWND main = CreateWindowExA(0, "SAMPMainWnd", MAIN_CAPTION, WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN,
                                wa.left + (wa.right - wa.left - ww) / 2, wa.top + (wa.bottom - wa.top - wh) / 2, ww, wh,
                                nullptr, g_menu, inst, nullptr);
    if (!main) return 1;

    FormCreate();
    Layout();

    bool run = HandleCommandLine() && CheckAnotherInstance();
    if (run) {
        ShowWindow(main, show);
        UpdateWindow(main);
        SetFocus(hLbServers);
    } else {
        DestroyWindow(main);
    }

    MSG msg;
    while (GetMessageA(&msg, nullptr, 0, 0) > 0) {
        if (!IsDialogMessageA(g_hMain, &msg)) {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
    }
    timeEndPeriod(1);
    CoUninitialize();
    return 0;
}
