#include "exgui.h"

struct MenuEntry {
    string text;
    int img;
    bool top, sep;
};

static std::deque<MenuEntry> g_entries;
static HBITMAP g_disabledMask[IC_COUNT];

static MenuEntry* Entry(const char* text, int img, bool top, bool sep) {
    for (auto& e : g_entries)
        if (e.text == text && e.img == img && e.top == top && e.sep == sep) return &e;
    g_entries.push_back({ text, img, top, sep });
    return &g_entries.back();
}

static void Insert(HMENU m, UINT id, HMENU sub, MenuEntry* e) {
    MENUITEMINFOA mi = { sizeof(mi) };
    mi.fMask = MIIM_ID | MIIM_STRING | MIIM_FTYPE | MIIM_DATA | (sub ? MIIM_SUBMENU : 0);
    mi.fType = MFT_OWNERDRAW | (e->sep ? MFT_SEPARATOR : 0);
    mi.wID = id;
    mi.hSubMenu = sub;
    mi.dwItemData = (ULONG_PTR)e;
    mi.dwTypeData = (LPSTR)e->text.c_str();
    InsertMenuItemA(m, GetMenuItemCount(m), TRUE, &mi);
}

void AddItem(HMENU m, int id, const char* text, int img) { Insert(m, id, nullptr, Entry(text, img, false, false)); }
void AddSub(HMENU m, HMENU sub, const char* text) { Insert(m, 0, sub, Entry(text, -1, true, false)); }
void Sep(HMENU m) { Insert(m, 0, nullptr, Entry("-", -1, false, true)); }

static HBITMAP MakeDisabledMask(int index) {
    IMAGEINFO ii;
    ImageList_GetImageInfo(g_il, index, &ii);
    int w = ii.rcImage.right - ii.rcImage.left, h = ii.rcImage.bottom - ii.rcImage.top;
    BITMAP bmi;
    GetObject(ii.hbmImage, sizeof(bmi), &bmi);
    BITMAPINFO bi = {};
    bi.bmiHeader.biSize = sizeof(bi.bmiHeader);
    bi.bmiHeader.biWidth = bmi.bmWidth;
    bi.bmiHeader.biHeight = -bmi.bmHeight;
    bi.bmiHeader.biPlanes = 1;
    bi.bmiHeader.biBitCount = 32;
    std::vector<DWORD> px(bmi.bmWidth * bmi.bmHeight), mk(bmi.bmWidth * bmi.bmHeight);
    HDC dc = CreateCompatibleDC(nullptr);
    GetDIBits(dc, ii.hbmImage, 0, bmi.bmHeight, px.data(), &bi, DIB_RGB_COLORS);
    if (ii.hbmMask) GetDIBits(dc, ii.hbmMask, 0, bmi.bmHeight, mk.data(), &bi, DIB_RGB_COLORS);
    bool alpha = false;
    for (int y = 0; y < h; y++)
        for (int x = 0; x < w; x++)
            if (px[(ii.rcImage.top + y) * bmi.bmWidth + ii.rcImage.left + x] >> 24) alpha = true;
    HBITMAP mono = CreateBitmap(w, h, 1, 1, nullptr);
    HGDIOBJ o = SelectObject(dc, mono);
    PatBlt(dc, 0, 0, w, h, WHITENESS);
    for (int y = 0; y < h; y++)
        for (int x = 0; x < w; x++) {
            int i = (ii.rcImage.top + y) * bmi.bmWidth + ii.rcImage.left + x;
            bool opaque = alpha ? (px[i] >> 24) >= 128 : !(mk[i] & 0xFFFFFF);
            if (opaque && (px[i] & 0xFFFFFF) != 0xFFFFFF) SetPixel(dc, x, y, RGB(0, 0, 0));
        }
    SelectObject(dc, o);
    DeleteDC(dc);
    return mono;
}

static void DrawImage(HDC dc, int x, int y, int index, bool enabled) {
    if (enabled) {
        ImageList_DrawEx(g_il, index, dc, x, y, 0, 0, CLR_NONE, CLR_NONE, ILD_NORMAL);
        return;
    }
    if (!g_disabledMask[index]) g_disabledMask[index] = MakeDisabledMask(index);
    int w, h;
    ImageList_GetIconSize(g_il, &w, &h);
    HDC src = CreateCompatibleDC(dc);
    HGDIOBJ o = SelectObject(src, g_disabledMask[index]);
    const DWORD ROP_DSPDxax = 0x00E20746;
    COLORREF tc = SetTextColor(dc, RGB(255, 255, 255)), bc = SetBkColor(dc, RGB(0, 0, 0));
    HGDIOBJ ob = SelectObject(dc, GetSysColorBrush(COLOR_BTNHIGHLIGHT));
    BitBlt(dc, x + 1, y + 1, w, h, src, 0, 0, ROP_DSPDxax);
    SelectObject(dc, GetSysColorBrush(COLOR_BTNSHADOW));
    BitBlt(dc, x, y, w, h, src, 0, 0, ROP_DSPDxax);
    SelectObject(dc, ob);
    SetTextColor(dc, tc);
    SetBkColor(dc, bc);
    SelectObject(src, o);
    DeleteDC(src);
}

static void DrawCheck(HDC dc, const RECT& g) {
    HBITMAP bm = LoadBitmapA(nullptr, MAKEINTRESOURCEA(OBM_CHECK));
    BITMAP b;
    GetObject(bm, sizeof(b), &b);
    HDC src = CreateCompatibleDC(dc);
    HGDIOBJ o = SelectObject(src, bm);
    COLORREF tc = SetTextColor(dc, RGB(0, 0, 0)), bc = SetBkColor(dc, RGB(255, 255, 255));
    BitBlt(dc, g.left + (g.right - g.left - b.bmWidth) / 2 + 1, g.top + (g.bottom - g.top - b.bmHeight) / 2 + 1,
        b.bmWidth, b.bmHeight, src, 0, 0, SRCAND);
    SetTextColor(dc, tc);
    SetBkColor(dc, bc);
    SelectObject(src, o);
    DeleteDC(src);
    DeleteObject(bm);
}

static HFONT MenuFont() {
    static HFONT f;
    if (!f) {
        NONCLIENTMETRICSA nm = { sizeof(nm) };
        SystemParametersInfoA(SPI_GETNONCLIENTMETRICS, sizeof(nm), &nm, 0);
        f = CreateFontIndirectA(&nm.lfMenuFont);
    }
    return f;
}

static void DoDrawText(HDC dc, const MenuEntry* e, RECT& r, bool selected, bool enabled, UINT flags) {
    string text = e->text;
    if ((flags & DT_CALCRECT) && text.empty()) text = " ";
    if (e->sep) {
        if (!(flags & DT_CALCRECT)) {
            RECT t = r;
            t.top += 4;
            DrawEdge(dc, &t, EDGE_ETCHED, BF_TOP);
        }
        return;
    }
    SetBkMode(dc, TRANSPARENT);
    if (!enabled) {
        if (!selected) {
            OffsetRect(&r, 1, 1);
            SetTextColor(dc, GetSysColor(COLOR_BTNHIGHLIGHT));
            DrawTextA(dc, text.c_str(), (int)text.size(), &r, flags);
            OffsetRect(&r, -1, -1);
        }
        SetTextColor(dc, GetSysColor(selected && GetSysColor(COLOR_HIGHLIGHT) == GetSysColor(COLOR_BTNSHADOW) ? COLOR_BTNHIGHLIGHT : COLOR_BTNSHADOW));
    }
    DrawTextA(dc, text.c_str(), (int)text.size(), &r, flags);
}

bool MeasureMenuItem(MEASUREITEMSTRUCT* mi) {
    if (mi->CtlType != ODT_MENU || !mi->itemData) return false;
    auto* e = (MenuEntry*)mi->itemData;
    int ilw, ilh;
    ImageList_GetIconSize(g_il, &ilw, &ilh);
    int width = 0, height = 0;
    if (e->top) {
        NONCLIENTMETRICSA nm = { sizeof(nm) };
        SystemParametersInfoA(SPI_GETNONCLIENTMETRICS, sizeof(nm), &nm, 0);
        width = nm.iMenuWidth;
        height = nm.iMenuHeight;
    }
    bool glyph = false;
    if (e->sep) {
        height = 5;
        width = -2;
    } else if (e->img > -1 || !e->top) {
        width = ilw;
        if (!e->top) height = ilh;
        glyph = true;
    } else
        width = -7;
    if (glyph && !e->top) width += 15;
    if (!e->top) height += 3;
    HDC dc = GetWindowDC(g_hMain);
    int save = SaveDC(dc);
    SelectObject(dc, MenuFont());
    RECT r = {};
    DoDrawText(dc, e, r, false, true, DT_LEFT | DT_EXPANDTABS | DT_SINGLELINE | DT_NOCLIP | DT_CALCRECT);
    RestoreDC(dc, save);
    ReleaseDC(g_hMain, dc);
    width += r.right - r.left + 7;
    mi->itemWidth = width;
    mi->itemHeight = height;
    return true;
}

bool DrawMenuItem(DRAWITEMSTRUCT* di) {
    if (di->CtlType != ODT_MENU || !di->itemData) return false;
    auto* e = (MenuEntry*)di->itemData;
    HDC dc = di->hDC;
    int save = SaveDC(dc);
    SelectObject(dc, MenuFont());
    UINT st = di->itemState;
    bool selected = st & ODS_SELECTED;
    bool enabled = !(st & (ODS_DISABLED | ODS_GRAYED));
    bool checked = st & ODS_CHECKED;
    COLORREF brush;
    if (selected && !e->top) {
        brush = GetSysColor(COLOR_HIGHLIGHT);
        SetTextColor(dc, GetSysColor(COLOR_HIGHLIGHTTEXT));
    } else if (st & ODS_INACTIVE) {
        brush = GetSysColor(COLOR_MENU);
        SetTextColor(dc, GetSysColor(COLOR_GRAYTEXT));
    } else {
        brush = GetSysColor(COLOR_MENU);
        SetTextColor(dc, GetSysColor(COLOR_MENUTEXT));
    }
    if (selected || (st & ODS_HOTLIGHT)) {
        brush = GetSysColor(COLOR_MENUHILIGHT);
        SetTextColor(dc, GetSysColor(COLOR_HIGHLIGHTTEXT));
    } else if (e->top)
        brush = GetSysColor(COLOR_MENUBAR);
    RECT r = di->rcItem;
    auto fill = [&](const RECT& rc) {
        SetDCBrushColor(dc, brush);
        FillRect(dc, &rc, (HBRUSH)GetStockObject(DC_BRUSH));
    };
    fill(r);
    int ilw, ilh;
    ImageList_GetIconSize(g_il, &ilw, &ilh);
    RECT g = { r.left + 1, r.top + 1, 0, 0 };
    bool glyph = false;
    if (e->sep) {
        g.left = 0;
        g.right = -4;
    } else {
        bool image = e->img > -1 || checked;
        if (image) {
            glyph = true;
            g.right = g.left + ilw;
            g.bottom = g.top + ilh;
            if (e->img > -1)
                DrawImage(dc, g.left, g.top, e->img, enabled);
            else
                DrawCheck(dc, g);
        } else if (!e->top) {
            g.right = g.left + ilw;
            g.bottom = g.top + ilh;
        } else {
            g.right = g.left;
            g.bottom = g.top;
        }
    }
    g.left--;
    g.top--;
    g.right += 2;
    g.bottom += 2;
    if (selected) {
        if (glyph) r.left = g.right + 1;
        if (!e->top) brush = GetSysColor(COLOR_HIGHLIGHT);
        fill(r);
    }
    if (!(selected && glyph)) r.left = g.right + 1;
    r.left += 2;
    r.right -= 1;
    UINT style = DT_EXPANDTABS | DT_SINGLELINE | DT_LEFT;
    if (st & ODS_NOACCEL) style |= DT_HIDEPREFIX;
    RECT save2 = r;
    DoDrawText(dc, e, r, selected, enabled, style | DT_CALCRECT | DT_NOCLIP);
    OffsetRect(&r, 0, ((save2.bottom - save2.top) - (r.bottom - r.top)) / 2);
    DoDrawText(dc, e, r, selected, enabled, style);
    RestoreDC(dc, save);
    return true;
}
