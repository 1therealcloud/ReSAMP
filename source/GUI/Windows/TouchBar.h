#pragma once

#include "../WinTypes.h"

class CDXUTButton;
class CDXUTDialog;

// sa-mp's keys on a touch screen. It only draws them: the gui's mouse is one finger, so CTouchInterface has the touches
class CTouchBar
{
public:
    enum
    {
        NUM_BUTTONS = 6
    };

    CTouchBar();

    void ResetDialogControls(CDXUTDialog* dialog);
    void SetButton(int button, const char* label, bool visible, bool pressed, float x, float y, float width, float height);            // the screen's pixels
    void Draw();

private:
    CDXUTDialog* m_pDialog;
    CDXUTButton* m_apButtons[NUM_BUTTONS];
};

extern CTouchBar* pTouchBar;
