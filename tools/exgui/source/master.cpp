#include "exgui.h"

static const wchar_t* MASTER_HOST = L"api.open.mp";
static const wchar_t* MASTER_PATH = L"/servers";

bool HttpsGet(const wchar_t* host, const wchar_t* path, string& out) {
    bool ok = false;
    HINTERNET ses = WinHttpOpen(L"Mozilla/5.0 (compatible; SA:MP v0.3.DL)", WINHTTP_ACCESS_TYPE_DEFAULT_PROXY,
                                WINHTTP_NO_PROXY_NAME, WINHTTP_NO_PROXY_BYPASS, 0);
    if (!ses) return false;
    WinHttpSetTimeouts(ses, 0, 60000, 30000, 20000);
    HINTERNET con = WinHttpConnect(ses, host, INTERNET_DEFAULT_HTTPS_PORT, 0);
    HINTERNET req = con ? WinHttpOpenRequest(con, L"GET", path, nullptr, WINHTTP_NO_REFERER,
                                             WINHTTP_DEFAULT_ACCEPT_TYPES, WINHTTP_FLAG_SECURE) : nullptr;
    if (req && WinHttpSendRequest(req, WINHTTP_NO_ADDITIONAL_HEADERS, 0, WINHTTP_NO_REQUEST_DATA, 0, 0, 0) &&
        WinHttpReceiveResponse(req, nullptr)) {
        DWORD status = 0, sz = sizeof(status);
        WinHttpQueryHeaders(req, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER, nullptr, &status, &sz, nullptr);
        if (status == 200) {
            ok = true;
            char buf[16384];
            DWORD got = 0;
            while (WinHttpReadData(req, buf, sizeof(buf), &got) && got) out.append(buf, got);
        }
    }
    if (req) WinHttpCloseHandle(req);
    if (con) WinHttpCloseHandle(con);
    WinHttpCloseHandle(ses);
    return ok;
}

static void PutUtf8(string& s, unsigned cp) {
    if (cp < 0x80) s += (char)cp;
    else if (cp < 0x800) { s += (char)(0xC0 | cp >> 6); s += (char)(0x80 | (cp & 0x3F)); }
    else if (cp < 0x10000) { s += (char)(0xE0 | cp >> 12); s += (char)(0x80 | (cp >> 6 & 0x3F)); s += (char)(0x80 | (cp & 0x3F)); }
    else { s += (char)(0xF0 | cp >> 18); s += (char)(0x80 | (cp >> 12 & 0x3F)); s += (char)(0x80 | (cp >> 6 & 0x3F)); s += (char)(0x80 | (cp & 0x3F)); }
}

std::vector<ServerInfo> ParseMasterList(const string& json, bool hostedOnly) {
    std::vector<ServerInfo> out;
    size_t i = 0, n = json.size();
    auto ws = [&] { while (i < n && (unsigned char)json[i] <= ' ') i++; };
    auto hex4 = [&](size_t p) -> unsigned {
        unsigned v = 0;
        for (size_t k = p; k < p + 4 && k < n; k++) {
            char c = json[k];
            v = v * 16 + (c >= '0' && c <= '9' ? c - '0' : (c | 32) >= 'a' && (c | 32) <= 'f' ? (c | 32) - 'a' + 10 : 0);
        }
        return v;
    };
    auto str = [&](string& v) {
        v.clear();
        for (i++; i < n && json[i] != '"'; i++) {
            char c = json[i];
            if (c != '\\' || i + 1 >= n) { v += c; continue; }
            c = json[++i];
            switch (c) {
            case 'n': v += '\n'; break;
            case 't': v += '\t'; break;
            case 'r': v += '\r'; break;
            case 'b': v += '\b'; break;
            case 'f': v += '\f'; break;
            case 'u': {
                unsigned cp = hex4(i + 1);
                i += 4;
                if (cp >= 0xD800 && cp < 0xDC00 && i + 6 < n && json[i + 1] == '\\' && json[i + 2] == 'u') {
                    unsigned lo = hex4(i + 3);
                    if (lo >= 0xDC00 && lo < 0xE000) { cp = 0x10000 + ((cp - 0xD800) << 10) + (lo - 0xDC00); i += 6; }
                }
                PutUtf8(v, cp);
                break;
            }
            default: v += c;
            }
        }
        i++;
    };
    auto skip = [&] {
        int depth = 0;
        for (; i < n; i++) {
            char c = json[i];
            if (c == '"') { string t; str(t); i--; continue; }
            if (c == '{' || c == '[') depth++;
            else if (c == '}' || c == ']') { if (depth == 0) return; depth--; }
            else if (c == ',' && depth == 0) return;
        }
    };

    ws();
    if (i >= n || json[i] != '[') return out;
    i++;
    while (true) {
        ws();
        if (i >= n || json[i] != '{') break;
        i++;
        string ip, pr, key;
        while (true) {
            ws();
            if (i >= n || json[i] != '"') break;
            str(key);
            ws();
            if (i >= n || json[i] != ':') break;
            i++;
            ws();
            size_t v0 = i;
            if (key == "ip" && i < n && json[i] == '"') str(ip);
            else skip();
            if (key == "pr") pr = Trim(json.substr(v0, i - v0));
            ws();
            if (i < n && json[i] == ',') { i++; continue; }
            break;
        }
        if (i < n && json[i] == '}') i++;

        ip = Trim(ip);
        if (!ip.empty() && (!hostedOnly || pr == "true")) {
            ServerInfo s;
            size_t c = ip.find(':');
            s.Address = c == string::npos ? ip : ip.substr(0, c);
            s.Port = c == string::npos ? 7777 : StrToIntDef(ip.substr(c + 1, 5), 7777);
            s.Tag = (WORD)s.Port;
            s.Ping = 9999;
            s.HostName = "(Retrieving info...) " + ip;
            out.push_back(std::move(s));
        }
        ws();
        if (i < n && json[i] == ',') { i++; continue; }
        break;
    }
    return out;
}

void MasterServerUpdateClick() {
    FormCtx pc;
    HWND popup = MakeForm(&pc, "Master Server Update", 300, 103, false, true);
    Lbl(popup, "Please Wait", 0, 24, 300, 13, fArial11B, DT_CENTER);
    Lbl(popup, "Retrieving list from master server...", 0, 56, 300, 13, fArial11B, DT_CENTER);
    ShowWindow(popup, SW_SHOW);
    UpdateWindow(popup);
    EnableWindow(g_hMain, FALSE);

    string json;
    std::vector<ServerInfo> list;
    bool ok = HttpsGet(MASTER_HOST, MASTER_PATH, json);
    if (ok) list = ParseMasterList(json, MasterFile == 2);

    ClearLists();
    Servers.clear();
    KillTimer(g_hMain, T_QUEUE);
    KillTimer(g_hMain, T_LIST);

    EnableWindow(g_hMain, TRUE);
    DestroyWindow(popup);
    SetActiveWindow(g_hMain);

    QueryQueue.clear();
    Servers = std::move(list);
    for (auto& s : Servers) QueryQueue.push_back(QueryKey(s));
    SetTimer(g_hMain, T_QUEUE, 100, nullptr);
    SetTimer(g_hMain, T_LIST, 200, nullptr);
    g_badHosts.clear();
}
