#include "DownloadWindow.h"

#include "../../Core/Platform/platform.h"
#include "../../Core/Timer.h"
#include "../DXUT/DXUTGui.h"
#include "../DXUT/FontRender.h"
#include "../Gui.h"

#include <stdio.h>
#include <string.h>

CDownloadWindow* pDownloadWindow;

static const char s_title[] = "Updating models..";

CDownloadWindow::CDownloadWindow()
{
    m_nX = m_nY = 0;
    m_nWidth = 640;
    m_nHeight = 300;
    m_nListHeight = 0;
    m_pDialog = nullptr;
    m_pList = nullptr;
    m_bVisible = FALSE;
    m_nColumnCount = 3;
    memset(m_szColumnTitles, 0, sizeof(m_szColumnTitles));
    StrCopy(m_szColumnTitles[0], "Type");
    StrCopy(m_szColumnTitles[1], "ID");
    StrCopy(m_szColumnTitles[2], "Progress");
    m_nColumnWidths[0] = 180;
    m_nColumnWidths[1] = 220;
    m_nColumnWidths[2] = 0;
    m_dwCompleted = 0;
    m_dwMode = 0xffffffff;
    m_dwRateTick = TickCount();
    m_dwRateBytes = 0;
    m_fRate = 0.0f;
    m_dwLeft = 0;
}

CDownloadWindow::~CDownloadWindow() {}

void CDownloadWindow::ResetDialogControls(CDXUTDialog* dialog)
{
    m_pDialog = dialog;
    if (!dialog)
        return;
    m_pList = new CDXUTListBox(dialog);
    dialog->AddControl(m_pList);
    m_pList->SetLocation(2, 2);
    m_pList->SetSize(m_nWidth - 4, m_nHeight - 35);
    m_pList->OnInit();
    m_pList->GetElement(0)->TextureColor.Init(0xc8ffffff, 0xc8808080, 0);
    m_pList->SetEnabled(false);
    m_pList->SetVisible(false);
    m_pList->m_nColumnCount = 2;
    m_pList->m_nColumnWidth[0] = m_nColumnWidths[0];
    m_pList->m_nColumnWidth[1] = m_nColumnWidths[1];
}

void CDownloadWindow::ResetFonts()
{
    if (!m_pDialog)
        return;
    m_pDialog->SetSize(m_nWidth, m_nHeight);
    Recalc();
    m_nListHeight = m_nHeight - m_pDialog->GetCaptionHeight();
    FontSize measured = pDefaultFont->GetLittleTextScreenSize("Y", 0);
    m_pList->SetLocation(2, measured.cy + 2);
    m_pList->SetSize(m_nWidth - 4, m_nListHeight - measured.cy - 4);
}

void CDownloadWindow::Recalc()
{
    if (!m_pDialog)
        return;
    m_nX = GuiScreenWidth() / 2 - m_nWidth / 2;
    m_nY = GuiScreenHeight() / 2 - m_nHeight / 2;
    m_pDialog->SetLocation(m_nX, m_nY);
}

void CDownloadWindow::GetRect(RECT* out)
{
    out->left = m_nX;
    out->right = m_nX + m_nWidth;
    out->top = m_nY;
    out->bottom = m_nY + m_nHeight;
}

void CDownloadWindow::Show(uint32 mode)
{
    if (!m_pDialog)
        return;
    m_dwMode = mode;
    FontSize measured = pDefaultFont->GetTextScreenSize("Y", 0);
    m_pDialog->SetCaptionText(s_title);
    m_pDialog->EnableCaption(true);
    m_pDialog->SetCaptionHeight(measured.cy + 4);
    m_pDialog->EnableKeyboardInput(false);
    m_pDialog->EnableMouseInput(false);
    m_pDialog->SetVisible(true);
    m_pList->SetVisible(true);
    m_pList->SetEnabled(true);
    ResetFonts();
    m_bVisible = TRUE;
}

void CDownloadWindow::Hide()
{
    if (m_pDialog)
        m_pDialog->SetVisible(false);
    m_bVisible = FALSE;
    ClearRecords();
    m_dwCompleted = 0;
    m_dwMode = 0xffffffff;
}

void CDownloadWindow::Draw()
{
    if (!m_bVisible)
        return;
    if (m_pDialog)
        m_pDialog->OnRender(10.0f);
    RECT rect;
    GetRect(&rect);
    rect.top += m_pDialog->GetCaptionHeight() + 3;
    rect.left += 16;
    for (int i = 0; i < m_nColumnCount; i++)
    {
        pDefaultFont->DrawLittleText(m_szColumnTitles[i], rect, DT_NOCLIP | DT_SINGLELINE, 0xffa9c4e4, true);
        rect.left += m_nColumnWidths[i];
    }
}

void CDownloadWindow::ClearRecords()
{
    m_records.clear();
    if (m_pList)
        m_pList->RemoveAllItems();
}

void CDownloadWindow::UpdateRecord(uint8 type, uint32 id, uint8 status, uint32 downloaded, uint32 total)
{
    if (!m_pList)
        return;
    // a file still loading is near the end
    DownloadRecord* record = nullptr;
    for (size_t i = m_records.size(); i-- > 0 && !record;)
        if (m_records[i].type == type && m_records[i].id == id)
            record = &m_records[i];
    char text[64];
    if (!record)
    {
        DownloadRecord added;
        added.row = (uint32)m_records.size();
        added.type = type;
        added.id = id;
        added.status = DOWNLOAD_QUEUED;
        added.downloaded = 0;
        added.total = total;
        m_records.push_back(added);
        record = &m_records.back();
        m_pList->AddItem(type == 1 ? "Model" : "Texture", nullptr, (uint32)-1);
        snprintf(text, sizeof(text), "0x%X", id);
        m_pList->SetSubItemText(record->row, 0, text);
        m_pList->SelectItem(record->row);
    }
    if (downloaded > record->downloaded)
        m_dwRateBytes += downloaded - record->downloaded;
    if (status == DOWNLOAD_DONE && record->status != DOWNLOAD_DONE)
        m_dwCompleted++;
    record->status = status;
    record->downloaded = downloaded;
    if (status == DOWNLOAD_FAILED)
        StrCopy(text, "Failed");
    else
        snprintf(text, sizeof(text), "%.0f %%", total ? 100.0 * downloaded / total : 0.0);
    m_pList->SetSubItemText(record->row, 1, text);
}

void CDownloadWindow::SetLeft(uint32 left)
{
    m_dwLeft = left;
    uint32 now = TickCount();
    if (now - m_dwRateTick > 1000)
    {
        m_fRate = m_dwRateBytes / 1024.0f / ((now - m_dwRateTick) / 1000.0f);
        m_dwRateTick = now;
        m_dwRateBytes = 0;
    }
    char title[96];
    snprintf(title, sizeof(title), "%s [%u/%u] (%.2f KB/s)", s_title, m_dwCompleted, m_dwCompleted + m_dwLeft, m_fRate);
    if (m_pDialog)
        m_pDialog->SetCaptionText(title);
}
