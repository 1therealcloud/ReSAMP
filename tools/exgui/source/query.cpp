#include "exgui.h"

void QueryServerInfo(const string& server, bool bPing, bool bInfo, bool bPlayers, bool bRules) {
    string host;
    int port;
    WORD tag = 0;
    size_t col = server.find(':');
    if (col != string::npos) {
        host = server.substr(0, col);
        size_t hash = server.find('#');
        if (hash != string::npos && hash > col) {
            port = StrToIntDef(server.substr(col + 1, hash - col - 1), 7777);
            tag = (WORD)StrToIntDef(server.substr(hash + 1), 0);
        } else {
            port = StrToIntDef(server.substr(col + 1), 7777);
        }
    } else {
        host = server;
        port = 7777;
    }
    if (tag == 0) tag = (WORD)port;

    host = GetIPFromHost(host);
    if (host.size() < 7 || host.size() > 15) return;
    unsigned long addr = inet_addr(host.c_str());
    if (addr == INADDR_NONE) return;

    unsigned char buf[15];
    memcpy(buf, "SAMP", 4);
    memcpy(buf + 4, &addr, 4);
    memcpy(buf + 8, &tag, 2);

    sockaddr_in to = {};
    to.sin_family = AF_INET;
    to.sin_port = htons((u_short)port);
    to.sin_addr.s_addr = addr;

    if (bInfo) {
        buf[10] = 'i';
        sendto(QuerySocket, (const char*)buf, 11, 0, (sockaddr*)&to, sizeof(to));
    }
    if (bPing) {
        buf[10] = 'p';
        DWORD ticks = timeGetTime();
        memcpy(buf + 11, &ticks, 4);
        sendto(QuerySocket, (const char*)buf, 15, 0, (sockaddr*)&to, sizeof(to));
    }
    if (bPlayers) {
        buf[10] = 'c';
        sendto(QuerySocket, (const char*)buf, 11, 0, (sockaddr*)&to, sizeof(to));
    }
    if (bRules) {
        buf[10] = 'r';
        sendto(QuerySocket, (const char*)buf, 11, 0, (sockaddr*)&to, sizeof(to));
    }
}

template <class T> static T Rd(const unsigned char* b, int pos) { T v; memcpy(&v, b + pos, sizeof(T)); return v; }

void QueryServerInfoParse(const string& srcIP, WORD srcPort, const unsigned char* buf, int len) {
    if (len < 11 || memcmp(buf, "SAMP", 4) != 0) return;
    string strIP = IntToStr(buf[4]) + "." + IntToStr(buf[5]) + "." + IntToStr(buf[6]) + "." + IntToStr(buf[7]);
    WORD port = Rd<WORD>(buf, 8);
    if (srcIP != strIP) return;

    int idx = -1;
    for (int i = 0; i < (int)Servers.size(); i++) {
        ServerInfo& s = Servers[i];
        if (s.DottedAddress.empty() && !s.HasAddress) {
            s.DottedAddress = GetIPFromHost(s.Address);
            s.HasAddress = true;
        }
        if ((s.Address == srcIP || s.DottedAddress == srcIP) && s.Port == srcPort) { idx = i; break; }
    }
    if (idx == -1) return;
    ServerInfo& s = Servers[idx];
    if (s.Tag != 0 && s.Tag != port) return;

    bool rsServers = false, rsPlayers = false, rsRules = false;
    int p = 11;
    switch (buf[10]) {
    case 'p':
        if (len == 15) {
            s.Ping = (int)(timeGetTime() - Rd<DWORD>(buf, 11));
            if (SelIdx() == idx) {
                double v = std::max(1, s.Ping);
                g_ping.push_back(v);
                if (g_ping.size() > 61) g_ping.pop_front();
                double mx = 0;
                for (double d : g_ping) mx = std::max(mx, d);
                g_pingMax = mx / 2 * 3;
                InvalidateRect(hChart, nullptr, FALSE);
            }
            rsServers = true;
        }
        break;

    case 'i': {
        s.Passworded = buf[p] != 0; p += 1;
        WORD w = std::min<WORD>(Rd<WORD>(buf, p), 1000); p += 2;
        s.Players = w;
        w = std::min<WORD>(Rd<WORD>(buf, p), 1000); p += 2;
        s.MaxPlayers = w;
        if (s.Players > s.MaxPlayers) s.Players = s.MaxPlayers;
        s.HostName = s.Mode = s.Map = "-";
        DWORD n = Rd<DWORD>(buf, p);
        if (n > 0 && n < 64) {
            p += 4; s.HostName.assign((const char*)buf + p, n); p += n;
            n = Rd<DWORD>(buf, p);
            if (n > 0 && n < 40) {
                p += 4; s.Mode.assign((const char*)buf + p, n); p += n;
                n = Rd<DWORD>(buf, p);
                if (n > 0 && n < 40) { p += 4; s.Map.assign((const char*)buf + p, n); }
            }
        }
        rsServers = true;
        QueryServerInfo(QueryKey(s), true, false, false, false);
        break;
    }

    case 'c': {
        WORD n = std::min<WORD>(Rd<WORD>(buf, p), 100); p += 2;
        s.Players = n;
        s.aPlayers.assign(n, PlayerInfo());
        for (int i = 0; i < n; i++) {
            unsigned char l = buf[p]; p += 1;
            if (p > len) break;
            s.aPlayers[i].Name.assign((const char*)buf + p, l); p += l;
            if (p > len) break;
            int sc = Rd<int>(buf, p);
            s.aPlayers[i].Score = std::min(std::max(sc, 0), 1000000);
            p += 4;
            if (p > len) break;
        }
        rsPlayers = true;
        break;
    }

    case 'r': {
        WORD n = std::min<WORD>(Rd<WORD>(buf, p), 30); p += 2;
        s.aRules.assign(n, RuleInfo());
        for (int i = 0; i < n; i++) {
            if (p > len) break;
            unsigned char l = buf[p]; p += 1;
            if (p > len) break;
            s.aRules[i].Rule.assign((const char*)buf + p, l); p += l;
            if (p > len) break;
            l = buf[p]; p += 1;
            if (p > len) break;
            s.aRules[i].Value.assign((const char*)buf + p, l); p += l;
        }
        rsRules = true;
        break;
    }
    }

    if (QueryQueue.empty()) UpdateServers();
    if (rsServers) InvalidateRect(hLbServers, nullptr, FALSE);
    if (rsPlayers) InvalidateRect(hLbPlayers, nullptr, FALSE);
    if (rsRules) InvalidateRect(hLbRules, nullptr, FALSE);
}

void OnRecv() {
    static unsigned char buf[65536 + 4096];
    while (true) {
        sockaddr_in from = {};
        int fl = sizeof(from);
        int n = recvfrom(QuerySocket, (char*)buf, 65536, 0, (sockaddr*)&from, &fl);
        if (n <= 0) break;
        memset(buf + n, 0, 4096);
        QueryServerInfoParse(inet_ntoa(from.sin_addr), ntohs(from.sin_port), buf, n);
    }
}
