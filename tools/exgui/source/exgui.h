#pragma once
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#define OEMRESOURCE
#define _CRT_SECURE_NO_WARNINGS
#define _WINSOCK_DEPRECATED_NO_WARNINGS
#include <winsock2.h>
#include <ws2tcpip.h>
#ifndef SIO_UDP_CONNRESET
#define SIO_UDP_CONNRESET _WSAIOW(IOC_VENDOR, 12)
#endif
#include <windows.h>
#include <windowsx.h>
#include <commctrl.h>
#include <commdlg.h>
#include <shlobj.h>
#include <shellapi.h>
#include <winhttp.h>
#include <mmsystem.h>
#include <uxtheme.h>
#include <vssym32.h>
#include <stdio.h>
#include <string>
#include <vector>
#include <deque>
#include <set>
#include <functional>
#include <algorithm>
#include "../resource.h"

#pragma comment(lib, "ws2_32.lib")
#pragma comment(lib, "comctl32.lib")
#pragma comment(lib, "comdlg32.lib")
#pragma comment(lib, "shell32.lib")
#pragma comment(lib, "winhttp.lib")
#pragma comment(lib, "winmm.lib")
#pragma comment(lib, "msimg32.lib")
#pragma comment(lib, "uxtheme.lib")
#pragma comment(lib, "ole32.lib")
#pragma comment(lib, "advapi32.lib")
#pragma comment(lib, "gdi32.lib")
#pragma comment(lib, "user32.lib")

using std::string;

inline const char* REG_KEY = "SOFTWARE\\SAMP";

enum {
    ID_CONNECT = 1000, ID_ADDSERVER, ID_DELETESERVER, ID_REFRESHSERVER, ID_MASTERUPDATE,
    ID_COPYINFO, ID_PROPERTIES, ID_SETTINGS, ID_HELPTOPICS, ID_ABOUT, ID_IMPORT, ID_EXPORT,
    ID_EXIT, ID_RCON, ID_VIEW_FILTER, ID_VIEW_STATUS, ID_SAMPCOM, ID_ADDTOFAV, ID_COPY,

    IDC_TOOLBAR = 2000, IDC_NAME, IDC_LOGO, IDC_HCSERVERS, IDC_LBSERVERS, IDC_HCPLAYERS,
    IDC_LBPLAYERS, IDC_HCRULES, IDC_LBRULES, IDC_URL, IDC_FMODE, IDC_FMAP, IDC_FEMPTY,
    IDC_FPASS, IDC_FFULL, IDC_SIADDR, IDC_STATUS, IDC_INFOLABEL,
};

#define WM_RECV        (WM_USER + 1)
#define WM_APP_SPLIT   (WM_APP + 1) // lParam = new size, INT_MIN = query current size
#define WM_APP_TOGGLE  (WM_APP + 2)
#define WM_APP_COPYDLG (WM_APP + 3)
#define WM_APP_SAVESTATE (WM_APP + 4)

enum { T_PING = 1, T_QUEUE = 2, T_LIST = 3 };

struct PlayerInfo { string Name; int Score = 0; };
struct RuleInfo { string Rule, Value; };
struct ServerInfo {
    string Address, DottedAddress;
    bool HasAddress = false;
    int Port = 0;
    WORD Tag = 0;
    string HostName;
    bool Passworded = false;
    int Players = 0, MaxPlayers = 0, Ping = 0;
    string Mode, Map;
    string ServerPassword, RconPassword;
    std::vector<PlayerInfo> aPlayers;
    std::vector<RuleInfo> aRules;
};

enum IconIndex { IC_SETTINGS, IC_COPY_INFO, IC_MASTER_UPDATE, IC_ABOUT, IC_HELP, IC_PADLOCK, IC_CONNECT, IC_REFRESH, IC_ADD_SERVER, IC_DELETE_SERVER, IC_PROPERTIES, IC_EXPORT, IC_IMPORT, IC_EXIT, IC_WEBSITE, IC_CONSOLE, IC_COUNT };

enum SortMode { smHostName, smPlayers, smPing, smMode, smMap };
enum SortDir { sdUp, sdDown };

inline std::vector<ServerInfo> Servers;
inline std::vector<int> g_list;
inline bool Filtered = true;
inline SortMode g_sortMode = smHostName, g_oldSortMode = smHostName;
inline SortDir g_sortDir = sdUp, g_oldSortDir = sdUp;
inline SOCKET QuerySocket = INVALID_SOCKET;
inline int SelServer = -1;
inline int PingCounter = 0;
inline int MasterFile = 0;
inline int g_tab = 0;
inline string gta_sa_exe, model_cache, artwork_proxy;
inline std::deque<string> QueryQueue;
inline std::set<string> g_badHosts;
inline bool FavoritesChanged = false;
inline std::deque<double> g_ping;
inline double g_pingMax = 50;

inline HINSTANCE g_inst;
inline HWND g_hMain, hTb, hLblName, hEdName, hLogo;
inline HWND hPnMain, hHcServers, hLbServers, hSpRight, hPnRight, hPnPlayers, hHcPlayers, hLbPlayers;
inline HWND hSplit1, hPnRules, hHcRules, hLbRules, hUrl;
inline HWND hPnBreak, hPnFilter, hGbFilter, hLblMode, hEdMode, hLblMap, hEdMap, hCbEmpty, hCbPass, hCbFull;
inline HWND hPnInfo, hGbInfo, hEdSIAddr, hSIPlayers, hSIPing, hSIMode, hSIMap, hChart;
inline HWND hTabs, hStatus;
inline HMENU g_menu, g_viewMenu;
inline HIMAGELIST g_il;
inline HBITMAP bmPadlock, bmPadlocked, bmLogo, bmBrowse;
inline HFONT fArial11, fArial11B, fArial12B, fArial13, fArial13B, fTahoma11, fUrl, fSans11, fVerdana11;
inline int g_dpi = 96;
inline int g_rightW, g_rulesH;
inline int g_playersCount = 0, g_rulesCount = 0;

struct FormCtx {
    std::function<LRESULT(HWND, UINT, WPARAM, LPARAM, bool&)> proc;
    int result = 0;
    bool done = false;
    int defId = 0;
    bool escClose = false;
    std::function<void(MSG&)> keyHook;
};

enum MsgDlgType { mtWarning, mtError, mtInformation, mtConfirmation, mtCustom };
enum { mbYes = 1, mbNo = 2, mbOK = 4, mbCancel = 8 };
int MessageDlg(const string& msg, MsgDlgType type, int buttons);

int S(int v);
string IntToStr(long long v);
int StrToIntDef(const string& s, int def);
string Trim(const string& s);
string Lower(string s);
string GetText(HWND h);
void SetText(HWND h, const string& s);
string ExtractFilePath(const string& p);
bool FileExists(const string& p);
HFONT MkFont(const char* face, int h, bool bold = false, bool italic = false, bool underline = false, bool aa = false);
HWND Ctl(HWND parent, const char* cls, const char* text, DWORD style, int x, int y, int w, int h, int id = 0, HFONT font = nullptr, DWORD ex = 0);
void Move(HWND h, int x, int y, int w, int hh);
string ClipboardText();
void SetClipboardText(const string& s);
void MsgError(const string& s);
COLORREF DarkenColor(COLORREF c);
void DrawBmp(HDC dc, HBITMAP b, int x, int y, int dw, int dh, bool transparent, COLORREF key = 0);
COLORREF BmpPixel(HBITMAP b, int x, int y);
bool RegRead(HKEY root, const char* key, const char* name, string& out);
bool RegReadBool(const char* name, bool& out);
void RegWrite(const char* name, const string& v);
void RegWriteBool(const char* name, bool v);
string GetUserFilesPath();
void SetupUserFilesFolder(string path);
int CALLBACK BrowseCallbackProc(HWND hwnd, UINT msg, LPARAM, LPARAM data);
bool BrowseForFolder(HWND owner, string& dir, const string& startDir, const string& title);
void GetGTAExe(HWND owner);
void HookFileDialog(OPENFILENAMEA& of);
void GetModelCacheFolder(HWND owner);
string GetIPFromHost(const string& host);
LRESULT CALLBACK FormProc(HWND h, UINT m, WPARAM w, LPARAM l);
HWND MakeForm(FormCtx* c, const char* title, int cw, int ch, bool dialog, bool centerOnMain);
HWND Lbl(HWND parent, const char* text, int x, int y, int w, int h, HFONT font, UINT align = DT_LEFT, int id = 0, DWORD extra = 0);
void MakeFlatEdit(HWND ed);
bool DrawLabelItem(DRAWITEMSTRUCT* d);
int RunModal(HWND f, FormCtx* c, HWND focus = nullptr);
bool InputQuery(const char* caption, const char* prompt, string& value);
LRESULT CALLBACK CopyEditProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR);
LRESULT CALLBACK DblToggleProc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR);
int LbSel(HWND lb);
int SelIdx();
string AddrPort(const ServerInfo& s);
string QueryKey(const ServerInfo& s);
void TbEnable(int id, bool on);
void MiEnable(int id, bool on);
void SetLbCount(HWND lb, int n);
void UpdateServers();
void ClearLists();
void RefreshServerClick();
void lbServersClick();
void ServerConnect(const string& server, const string& port, const string& password);
void ConnectClick();
void AddServer(string server);
void AddServerClick();
void DeleteServerClick();
void CopyServerInfoClick();
void TabsChange(int newTab);
void SetTab(int tab);
bool ReadStr(FILE* f, string& s);
void WriteStr(FILE* f, const string& s);
void ImportFavorites(const string& fileName, bool addToFavs);
void ExportFavorites(const string& fileName, bool exportPasswords);
string UserData();
int ImportFavoritesDialog();
bool ExportFavoritesDialog();
void ImportFavoritesClick();
void ExportFavoritesClick();
bool HttpsGet(const wchar_t* host, const wchar_t* path, string& out);
std::vector<ServerInfo> ParseMasterList(const string& json, bool hostedOnly);
void MasterServerUpdateClick();
void QueryServerInfo(const string& server, bool bPing, bool bInfo, bool bPlayers, bool bRules);
void QueryServerInfoParse(const string& srcIP, WORD srcPort, const unsigned char* buf, int len);
void OnRecv();
void SectionRects(HWND hc, RECT* r, int n);
void DrawRowBase(HDC dc, const RECT& r, int index, bool selected);
void VLine(HDC dc, int x, int y1, int y2);
void CellText(HDC dc, const RECT& sec, const RECT& row, const string& s);
void OnDrawItem(DRAWITEMSTRUCT* d);
void HeaderClick(int section);
LRESULT CALLBACK PanelProc(HWND h, UINT m, WPARAM w, LPARAM l);
HWND MkPanel(HWND parent, HBRUSH bg = nullptr);
LRESULT CALLBACK SplitProc(HWND h, UINT m, WPARAM w, LPARAM l);
LRESULT CALLBACK TabsProc(HWND h, UINT m, WPARAM w, LPARAM l);
LRESULT CALLBACK ChartProc(HWND h, UINT m, WPARAM w, LPARAM l);
LRESULT CALLBACK LogoProc(HWND h, UINT m, WPARAM w, LPARAM l);
void AboutClick();
void ServerPropertiesClick();
void SettingsClick();
void RemoteConsoleClick();
int WebRunDialog(const string& text);
HIMAGELIST LoadImageList();
void AddItem(HMENU m, int id, const char* text, int img);
void Sep(HMENU m);
void AddSub(HMENU m, HMENU sub, const char* text);
bool MeasureMenuItem(MEASUREITEMSTRUCT* mi);
bool DrawMenuItem(DRAWITEMSTRUCT* di);
HMENU BuildMainMenu();
void ShowServersPopup(LPARAM l);
void ToggleFilterServerInfo();
void Layout();
HWND MkHeader(HWND parent, int id, DWORD extra, const std::vector<std::pair<const char*, int>>& cols);
HWND MkList(HWND parent, int id);
void CreateMainControls(HWND w);
bool IsInfoArea(HWND h);
void OnCommand(int id, int code, HWND ctl);
LRESULT OnNotify(NMHDR* n);
void OnTimer(UINT_PTR id);
LRESULT CALLBACK MainProc(HWND h, UINT m, WPARAM w, LPARAM l);
bool CheckAnotherInstance();
void FormCreate();
bool HandleCommandLine();
void RegisterClasses();
