#pragma once

// samp client gui: entry points the engine calls and the global gui objects

#include "../World/Objects/ObjectMaterialText.h"
#include "DXUT/fontrender.h"
#include "DXUT/guibase.h"
#include "Labels/chatbubble.h"
#include "Labels/label.h"
#include "Labels/playertags.h"
#include "TextDraw/textdraw.h"
#include "TextDraw/textdrawselection.h"
#include "Windows/chatwindow.h"
#include "Windows/cmdwindow.h"
#include "Windows/deathwindow.h"
#include "Windows/dialog.h"
#include "Windows/downloadwindow.h"
#include "Windows/helpdialog.h"
#include "Windows/netstats.h"
#include "Windows/scoreboard.h"
#include "Windows/spawnscreen.h"
#include "objectedit.h"
#include "wintypes.h"

class CDXUTDialog;
class CDXUTDialogResourceManager;

// samp's shared dxut dialogs, made in GuiInitialise like ClientInitializeGui
extern CDXUTDialogResourceManager* g_pDialogResources;
extern CDXUTDialog* g_pGameUiDialog; // chat input box and chat scroll bar
extern CDXUTDialog* g_pSpawnDialog;  // class selection buttons
extern CDXUTDialog* g_pScoreboardDialog;
extern CDXUTDialog* g_pServerDialog; // ShowPlayerDialog
extern CDXUTDialog* g_pDownloadDialog;

// engine hooks
void GuiPreRender(); // before the main camera update, render-to-texture work
void GuiRender2d();  // end of Render2dStuff: input enabling and the textdraws
void GuiRender();    // samp's present hook: the frame's last draws, before the camera's end update
// MainWndProc, true when the message was consumed by the gui
bool GuiWndProc(HWND window, UINT message, WPARAM wparam, LPARAM lparam);
void GuiShutdown();
// the scripts' drawing (false while the menu is up: the frame's draws are dropped) and their dialogs' messages
void GuiSetScriptHooks(void (*render)(bool draw), bool (*msgProc)(UINT message, WPARAM wparam, LPARAM lparam));

void GuiInitialise();
void GuiRecreateFonts();
bool GuiIsMenuVisible();

// the hud and the radar are off while sa-mp's EnableHUD(FALSE) state holds
bool GuiHudHidden();
