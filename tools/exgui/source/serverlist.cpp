#include "exgui.h"

int LbSel(HWND lb) { return (int)SendMessageA(lb, LB_GETCURSEL, 0, 0); }

int SelIdx() {
    int s = LbSel(hLbServers);
    if (s < 0 || s >= (int)g_list.size()) return -1;
    int idx = g_list[s];
    return idx < (int)Servers.size() ? idx : -1;
}

string AddrPort(const ServerInfo& s) { return s.Address + ":" + IntToStr(s.Port); }
string QueryKey(const ServerInfo& s) { return AddrPort(s) + "#" + IntToStr(s.Tag); }

void TbEnable(int id, bool on) { SendMessageA(hTb, TB_ENABLEBUTTON, id, MAKELONG(on ? TRUE : FALSE, 0)); }
void MiEnable(int id, bool on) { EnableMenuItem(g_menu, id, MF_BYCOMMAND | (on ? MF_ENABLED : MF_GRAYED)); }

static int CompareText(const string& a, const string& b) {
    size_t n = std::min(a.size(), b.size());
    for (size_t i = 0; i < n; i++) {
        unsigned char x = a[i], y = b[i];
        if (x >= 'a' && x <= 'z') x -= 32;
        if (y >= 'a' && y <= 'z') y -= 32;
        if (x != y) return (int)x - (int)y;
    }
    return (int)a.size() - (int)b.size();
}

static int CompareServers(const ServerInfo& a, const ServerInfo& b) {
    switch (g_sortMode) {
    case smHostName: return CompareText(a.HostName, b.HostName);
    case smPlayers:  return a.Players > b.Players ? 1 : a.Players == b.Players ? 0 : -1;
    case smPing:     return a.Ping > b.Ping ? 1 : a.Ping == b.Ping ? 0 : -1;
    case smMode:     return CompareText(a.Mode, b.Mode);
    case smMap:      return CompareText(a.Map, b.Map);
    }
    return 0;
}

static void SortArray(std::vector<ServerInfo>& v, int L, int R) {
    if (R <= L) return;
    struct { int Ls, Rs; } stack[65];
    int level = 1;
    stack[level] = { L, R };
    do {
        L = stack[level].Ls;
        R = stack[level].Rs;
        level--;
        do {
            int I = L, J = R;
            ServerInfo P = v[(L + R) / 2];
            do {
                while (CompareServers(v[I], P) < 0) I++;
                while (CompareServers(v[J], P) > 0) J--;
                if (I <= J) {
                    std::swap(v[I], v[J]);
                    I++;
                    J--;
                }
            } while (I <= J);
            if (I < R) {
                if (++level > 64) return;
                stack[level] = { I, R };
            }
            R = J;
        } while (L < R);
    } while (level != 0);
}

void SetLbCount(HWND lb, int n) { SendMessageA(lb, LB_SETCOUNT, n, 0); }

void UpdateServers() {
    bool tracking = !QueryQueue.empty();
    if (tracking) SendMessageA(hLbServers, WM_SETREDRAW, FALSE, 0);

    int topSaved = (int)SendMessageA(hLbServers, LB_GETTOPINDEX, 0, 0);
    int top2 = (int)SendMessageA(hLbPlayers, LB_GETTOPINDEX, 0, 0);
    int top3 = (int)SendMessageA(hLbRules, LB_GETTOPINDEX, 0, 0);

    int idx = -1;
    int actual = LbSel(hLbServers);
    string oldServ;
    if (actual != -1 && actual < (int)g_list.size()) {
        idx = g_list[actual];
        if (idx < (int)Servers.size()) oldServ = AddrPort(Servers[idx]);
    } else {
        actual = -1;
    }

    bool sorted = false;
    if (g_oldSortMode != g_sortMode || g_oldSortDir != g_sortDir) {
        g_oldSortMode = g_sortMode;
        g_oldSortDir = g_sortDir;
        sorted = true;
        SortArray(Servers, 0, (int)Servers.size() - 1);
        if (actual != -1 && idx != -1)
            for (int i = 0; i < (int)Servers.size(); i++)
                if (AddrPort(Servers[i]) == oldServ) { idx = i; break; }
    }

    std::vector<int> nl;
    if (Filtered) {
        string fMode = Lower(GetText(hEdMode)), fMap = Lower(GetText(hEdMap));
        bool notFull = Button_GetCheck(hCbFull) == BST_CHECKED;
        bool notEmpty = Button_GetCheck(hCbEmpty) == BST_CHECKED;
        bool noPass = Button_GetCheck(hCbPass) == BST_CHECKED;
        for (int i = 0; i < (int)Servers.size(); i++) {
            const ServerInfo& s = Servers[i];
            bool out = false;
            if (!fMode.empty() && Lower(s.Mode).find(fMode) == string::npos) out = true;
            if (!fMap.empty() && Lower(s.Map).find(fMap) == string::npos) out = true;
            if (notFull && s.Players == s.MaxPlayers) out = true;
            if (notEmpty && s.Players == 0) out = true;
            if (noPass && s.Passworded) out = true;
            if (s.MaxPlayers < 1 && MasterFile != 0) out = true;
            if (!out) nl.push_back(i);
        }
        if (g_sortDir == sdDown) std::reverse(nl.begin(), nl.end());
    } else {
        for (int i = 0; i < (int)Servers.size(); i++)
            if (Servers[i].MaxPlayers > 0 || MasterFile == 0) nl.push_back(i);
        if (g_sortDir == sdDown) std::reverse(nl.begin(), nl.end());
    }

    if (nl != g_list) {
        g_list = nl;
        SetLbCount(hLbServers, (int)g_list.size());
        SendMessageA(hLbServers, LB_SETTOPINDEX, topSaved, 0);
    }

    if (actual != -1 && idx != -1 && idx < (int)Servers.size()) {
        const ServerInfo& s = Servers[idx];
        if ((int)s.aPlayers.size() != g_playersCount) {
            g_playersCount = (int)s.aPlayers.size();
            SetLbCount(hLbPlayers, g_playersCount);
            SendMessageA(hLbPlayers, LB_SETTOPINDEX, top2, 0);
        }
        string url;
        for (auto& r : s.aRules)
            if (r.Rule == "weburl") url = Trim(r.Value);
        SetText(hUrl, url);
        if ((int)s.aRules.size() != g_rulesCount) {
            g_rulesCount = (int)s.aRules.size();
            SetLbCount(hLbRules, g_rulesCount);
            SendMessageA(hLbRules, LB_SETTOPINDEX, top3, 0);
        }
    }

    int count = (int)g_list.size();
    if (sorted || !oldServ.empty()) {
        for (int i = 0; i < count; i++)
            if (AddrPort(Servers[g_list[i]]) == oldServ) { SendMessageA(hLbServers, LB_SETCURSEL, i, 0); break; }
    } else if (actual != -1 && actual < count) {
        SendMessageA(hLbServers, LB_SETCURSEL, actual, 0);
    }

    if (Filtered) {
        int si = SelIdx();
        if (si != -1) {
            const ServerInfo& s = Servers[si];
            SetText(hEdSIAddr, AddrPort(s));
            SetText(hSIPlayers, IntToStr(s.Players) + " / " + IntToStr(s.MaxPlayers));
            SetText(hSIPing, IntToStr(s.Ping));
            SetText(hSIMode, s.Mode);
            SetText(hSIMap, s.Map);
            SetText(hGbInfo, " Server Info: " + s.HostName + " ");
        }
    }

    long long totSlots = 0, totPlayers = 0;
    for (auto& s : Servers) { totSlots += s.MaxPlayers; totPlayers += s.Players; }
    string st = "Servers: " + IntToStr(totPlayers) + " players, playing on " + IntToStr(count) +
                " servers. (" + IntToStr(totSlots) + " player slots available)";
    SendMessageA(hStatus, SB_SETTEXTA, SB_SIMPLEID, (LPARAM)st.c_str());

    if (LbSel(hLbServers) == -1 && count > 0) SendMessageA(hLbServers, LB_SETCURSEL, 0, 0);
    if (count >= topSaved) SendMessageA(hLbServers, LB_SETTOPINDEX, topSaved, 0);
    if (tracking) {
        SendMessageA(hLbServers, WM_SETREDRAW, TRUE, 0);
        InvalidateRect(hLbServers, nullptr, TRUE);
    }
}

void ClearLists() {
    g_list.clear();
    SetLbCount(hLbServers, 0);
    g_playersCount = g_rulesCount = 0;
    SetLbCount(hLbPlayers, 0);
    SetLbCount(hLbRules, 0);
}

void RefreshServerClick() {
    int idx = SelIdx();
    if (idx == -1) return;
    QueryServerInfo(QueryKey(Servers[idx]), true, true, true, true);
}

void lbServersClick() {
    int sel = LbSel(hLbServers);
    if (SelServer != sel) {
        SelServer = sel;
        g_ping.clear();
        InvalidateRect(hChart, nullptr, TRUE);
    }
    g_playersCount = g_rulesCount = 0;
    SetLbCount(hLbPlayers, 0);
    SetLbCount(hLbRules, 0);

    bool en = sel != -1;
    TbEnable(ID_DELETESERVER, MasterFile == 0);
    MiEnable(ID_DELETESERVER, MasterFile == 0);
    for (int id : { ID_CONNECT, ID_REFRESHSERVER, ID_COPYINFO, ID_PROPERTIES }) {
        TbEnable(id, en);
        MiEnable(id, en);
    }

    if (sel == -1) {
        SetText(hEdSIAddr, "- - -");
        SetText(hSIPlayers, "- - -");
        SetText(hSIPing, "- - -");
        SetText(hSIMode, "- - -");
        SetText(hSIMap, "- - -");
        SetText(hGbInfo, " Server Info ");
        return;
    }
    RefreshServerClick();
}

void ServerConnect(const string& server, const string& port, const string& password) {
    if (!FileExists(gta_sa_exe)) {
        MsgError("GTA: San Andreas executable not found.\r\n(" + gta_sa_exe + ")\r\n\r\nPlease locate it now.");
        GetGTAExe(g_hMain);
    }
    if (!FileExists(gta_sa_exe)) {
        MsgError("GTA: San Andreas executable STILL not found.\r\n(" + gta_sa_exe + ")\r\n\r\nAborting launch.");
        return;
    }
    string ip = GetIPFromHost(server);
    if (ip.empty()) ip = server;
    string cmd = "\"" + gta_sa_exe + "\" -c -n " + GetText(hEdName) + " -h " + ip + " -p " + port;
    if (!password.empty()) cmd += " -z " + password;

    STARTUPINFOA si = { sizeof(si) };
    PROCESS_INFORMATION pi = {};
    std::vector<char> buf(cmd.begin(), cmd.end());
    buf.push_back(0);
    string dir = ExtractFilePath(gta_sa_exe);
    if (!CreateProcessA(nullptr, buf.data(), nullptr, nullptr, FALSE, NORMAL_PRIORITY_CLASS, nullptr,
                        dir.empty() ? nullptr : dir.c_str(), &si, &pi)) {
        MsgError("Unable to execute.");
        return;
    }
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
}

void ConnectClick() {
    int idx = SelIdx();
    if (idx == -1) return;
    string pwd = Servers[idx].ServerPassword;
    if (Servers[idx].Passworded)
        if (!InputQuery("Server Password", "This server requires a password...", pwd)) return;
    if (GetText(hEdName).empty()) {
        string nick;
        if (!InputQuery("Who are you?", "Enter your nickname/handle...", nick)) return;
        if (nick.empty()) return;
        SetWindowTextA(hEdName, nick.c_str());
    }
    ServerConnect(Servers[idx].Address, IntToStr(Servers[idx].Port), pwd);
}

void AddServer(string server) {
    server = Trim(server);
    ServerInfo s;
    size_t c = server.find(':');
    if (c != string::npos) {
        s.Address = server.substr(0, c);
        s.Port = StrToIntDef(server.substr(c + 1, 5), 7777);
    } else {
        s.Address = server;
        s.Port = 7777;
    }
    s.HostName = "(Retrieving info...) " + AddrPort(s);
    for (auto& o : Servers)
        if (o.Address == s.Address && o.Port == s.Port) {
            MsgError("This server is already on your list.");
            UpdateServers();
            return;
        }
    Servers.push_back(s);
    QueryQueue.push_back(server);
    ExportFavorites(UserData(), true);
    FavoritesChanged = true;
    UpdateServers();
}

void AddServerClick() {
    string server = ClipboardText();
    if (MasterFile != 0) {
        int idx = SelIdx();
        if (idx != -1) server = AddrPort(Servers[idx]);
        SetTab(0);
    }
    if (InputQuery("Add Server", "Enter new server HOST:PORT...", server) && !server.empty())
        AddServer(server);
}

void DeleteServerClick() {
    int sel = LbSel(hLbServers);
    if (sel == -1 || g_tab != 0) return;
    int idx = SelIdx();
    if (idx == -1) return;
    g_list.erase(g_list.begin() + sel);
    SendMessageA(hLbServers, LB_SETCURSEL, (WPARAM)-1, 0);
    Servers.erase(Servers.begin() + idx);
    for (auto& i : g_list) if (i > idx) i--;
    SetLbCount(hLbServers, (int)g_list.size());
    UpdateServers();
    ExportFavorites(UserData(), true);
    FavoritesChanged = true;
}

void CopyServerInfoClick() {
    int idx = SelIdx();
    if (idx == -1) return;
    const ServerInfo& s = Servers[idx];
    SetClipboardText("HostName: " + s.HostName + "\r\n" +
                     "Address:  " + AddrPort(s) + "\r\n" +
                     "Players:  " + IntToStr(s.Players) + " / " + IntToStr(s.MaxPlayers) + "\r\n" +
                     "Ping:     " + IntToStr(s.Ping) + "\r\n" +
                     "Mode:     " + s.Mode + "\r\n" +
                     "Language: " + s.Map);
}

void TabsChange(int newTab) {
    if (g_tab == 0 && FavoritesChanged) {
        ExportFavorites(UserData(), true);
        FavoritesChanged = false;
    }
    QueryQueue.clear();
    ClearLists();
    Servers.clear();

    if (newTab == 0 && FileExists(UserData())) ImportFavorites(UserData(), false);

    UpdateServers();

    TbEnable(ID_MASTERUPDATE, newTab != 0);
    MiEnable(ID_MASTERUPDATE, newTab != 0);
    MiEnable(ID_ADDSERVER, newTab == 0);
    TbEnable(ID_DELETESERVER, newTab == 0);
    MiEnable(ID_DELETESERVER, newTab == 0);

    if (!g_list.empty()) SendMessageA(hLbServers, LB_SETCURSEL, 0, 0);
    MasterFile = newTab;
    lbServersClick();
    if (newTab != 0) MasterServerUpdateClick();
    g_badHosts.clear();
    g_tab = newTab;
    InvalidateRect(hTabs, nullptr, TRUE);
}

void SetTab(int tab) {
    if (tab != g_tab) TabsChange(tab);
}
