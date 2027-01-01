#include "TouchBar.h"

#include "../DXUT/DXUTGui.h"
#include "../DXUT/GuiBase.h"

CTouchBar* pTouchBar;

CTouchBar::CTouchBar() : m_pDialog(nullptr), m_apButtons{} {}

void CTouchBar::ResetDialogControls(CDXUTDialog* dialog)
{
    m_pDialog = dialog;
    if (!dialog)
        return;
    for (int i = 0; i < NUM_BUTTONS; i++)
    {
        dialog->AddButton(i, "", 0, 0, 0, 0, 0, false, &m_apButtons[i]);
        m_apButtons[i]->SetVisible(false);
    }
}

void CTouchBar::SetButton(int button, const char* label, bool visible, bool pressed, float x, float y, float width, float height)
{
    CDXUTButton* control = m_apButtons[button];
    if (!control)
        return;
    control->SetVisible(visible);
    if (!visible)
        return;
    const float scale = GuiPixelScale();
    if (strcmp(control->GetText(), label) != 0)
        control->SetText(label);
    control->SetPressed(pressed);
    control->SetLocation((int)(x / scale), (int)(y / scale));
    control->SetSize((int)(width / scale), (int)(height / scale));
}

void CTouchBar::Draw()
{
    if (m_pDialog)
        m_pDialog->OnRender(10.0f);
}
