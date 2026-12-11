#include "exgui.h"

static const int FavoritesFileVersion = 1;

bool ReadStr(FILE* f, string& s) {
    int len = 0;
    if (fread(&len, 4, 1, f) != 1 || len < 0 || len > (1 << 20)) return false;
    s.assign(len, '\0');
    return len == 0 || fread(&s[0], 1, len, f) == (size_t)len;
}

void WriteStr(FILE* f, const string& s) {
    int len = (int)s.size();
    fwrite(&len, 4, 1, f);
    if (len) fwrite(s.data(), 1, len, f);
}

void ImportFavorites(const string& fileName, bool addToFavs) {
    FILE* f = fopen(fileName.c_str(), "rb");
    if (!f) { MessageBoxA(g_hMain, "File not found.", "SA-MP 0.3", MB_ICONSTOP); return; }
    char tag[4] = {};
    int ver = 0, count = 0;
    if (fread(tag, 1, 4, f) != 4 || memcmp(tag, "SAMP", 4) != 0) {
        MsgError("Invalid SA-MP file.");
        fclose(f);
        return;
    }
    if (fread(&ver, 4, 1, f) != 1 || ver != FavoritesFileVersion) {
        MsgError("Bad SA-MP favorites file version.\r\n\r\nYour client may need updating.");
        fclose(f);
        return;
    }
    fread(&count, 4, 1, f);
    if (!addToFavs) Servers.clear();

    for (int j = 0; j < count; j++) {
        ServerInfo s;
        if (!ReadStr(f, s.Address)) break;
        if (fread(&s.Port, 4, 1, f) != 1) break;
        if (!ReadStr(f, s.HostName) || !ReadStr(f, s.ServerPassword) || !ReadStr(f, s.RconPassword)) break;
        bool dup = false;
        for (auto& o : Servers)
            if (o.Address == s.Address && o.Port == s.Port) { dup = true; break; }
        s.Ping = 9999;
        s.Tag = (WORD)s.Port;
        if (!dup) {
            QueryQueue.push_back(QueryKey(s));
            Servers.push_back(std::move(s));
        }
    }
    fclose(f);
    UpdateServers();
}

void ExportFavorites(const string& fileName, bool exportPasswords) {
    FILE* f = fopen(fileName.c_str(), "wb");
    if (!f) return;
    fwrite("SAMP", 1, 4, f);
    int v = FavoritesFileVersion;
    fwrite(&v, 4, 1, f);
    v = (int)Servers.size();
    fwrite(&v, 4, 1, f);
    for (auto& s : Servers) {
        WriteStr(f, s.Address);
        fwrite(&s.Port, 4, 1, f);
        WriteStr(f, s.HostName);
        if (exportPasswords) {
            WriteStr(f, s.ServerPassword);
            WriteStr(f, s.RconPassword);
        } else {
            WriteStr(f, "");
            WriteStr(f, "");
        }
    }
    fclose(f);
}

string UserData() { return GetUserFilesPath() + "USERDATA.DAT"; }

int ImportFavoritesDialog() {
    FormCtx c;
    HWND f = MakeForm(&c, "Import Favorites", 204, 108, true, false);
    SendMessageA(f, WM_SETFONT, (WPARAM)fVerdana11, FALSE);
    HWND rbAdd = Ctl(f, "BUTTON", "Add to current favorites", WS_TABSTOP | WS_GROUP | BS_AUTORADIOBUTTON, 16, 16, 169, 17, 0, fArial11);
    Ctl(f, "BUTTON", "Replace current favorites", BS_AUTORADIOBUTTON, 16, 40, 169, 17, 0, fArial11);
    Ctl(f, "BUTTON", "OK", WS_TABSTOP | WS_GROUP, 64, 72, 75, 25, 10, fArial11);
    Button_SetCheck(rbAdd, BST_CHECKED);
    bool add = true;
    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND && LOWORD(w) == 10) { c.result = IDOK; c.done = true; handled = true; }
        if (m == WM_DESTROY) add = Button_GetCheck(rbAdd) == BST_CHECKED;
        return 0;
    };
    RunModal(f, &c, rbAdd);
    return add ? 1 : 0;
}

bool ExportFavoritesDialog() {
    FormCtx c;
    HWND f = MakeForm(&c, "Export Favorites", 204, 83, true, false);
    SendMessageA(f, WM_SETFONT, (WPARAM)fVerdana11, FALSE);
    HWND cb = Ctl(f, "BUTTON", "Include Saved Passwords", WS_TABSTOP | BS_AUTOCHECKBOX, 16, 16, 169, 17, 0, fArial11);
    Ctl(f, "BUTTON", "OK", WS_TABSTOP, 64, 48, 75, 25, 10, fArial11);
    bool inc = false;
    c.proc = [&](HWND, UINT m, WPARAM w, LPARAM, bool& handled) -> LRESULT {
        if (m == WM_COMMAND && LOWORD(w) == 10) { c.result = IDOK; c.done = true; handled = true; }
        if (m == WM_DESTROY) inc = Button_GetCheck(cb) == BST_CHECKED;
        return 0;
    };
    RunModal(f, &c, cb);
    return inc;
}

static const char* FAV_FILTER = "SA-MP Favorites List (*.fav)\0*.fav\0";

void ImportFavoritesClick() {
    SetTab(0);
    char file[MAX_PATH] = "";
    OPENFILENAMEA of = { sizeof(of) };
    of.hwndOwner = g_hMain;
    of.lpstrFilter = FAV_FILTER;
    of.lpstrFile = file;
    of.nMaxFile = MAX_PATH;
    of.lpstrDefExt = "fav";
    of.lpstrTitle = "Import Favorites";
    of.Flags = OFN_EXPLORER | OFN_ENABLESIZING | OFN_FILEMUSTEXIST;
    HookFileDialog(of);
    if (!GetOpenFileNameA(&of)) return;
    bool add = ImportFavoritesDialog() != 0;
    ImportFavorites(file, add);
    ExportFavorites(UserData(), true);
}

void ExportFavoritesClick() {
    SetTab(0);
    char file[MAX_PATH] = "";
    OPENFILENAMEA of = { sizeof(of) };
    of.hwndOwner = g_hMain;
    of.lpstrFilter = FAV_FILTER;
    of.lpstrFile = file;
    of.nMaxFile = MAX_PATH;
    of.lpstrDefExt = "fav";
    of.lpstrTitle = "Export Favorites";
    of.Flags = OFN_EXPLORER | OFN_ENABLESIZING | OFN_HIDEREADONLY;
    HookFileDialog(of);
    if (!GetSaveFileNameA(&of)) return;
    if (FileExists(file)) {
        string q = string("File '") + file + "' already exists. Overwrite?";
        if (MessageDlg(q, mtConfirmation, mbYes | mbNo) == IDNO) return;
    }
    bool pw = ExportFavoritesDialog();
    ExportFavorites(file, pw);
}
