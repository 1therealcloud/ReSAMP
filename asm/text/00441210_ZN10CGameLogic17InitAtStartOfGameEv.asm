.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic13ActivePlayersE:byte
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic20nPrintFocusHelpTimerE:byte
extern _ZN10CGameLogic22bScriptCoopGameGoingOnE:byte
extern _ZN10CGameLogic22nPrintFocusHelpCounterE:byte
extern _ZN10CGameLogic24NumAfterDeathStartPointsE:byte
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CGameLogic9SkipStateE:byte
public _ZN10CGameLogic17InitAtStartOfGameEv
.text segment byte public use32 'CODE'
_ZN10CGameLogic17InitAtStartOfGameEv:
xor eax, eax
mov byte ptr ds:[_ZN10CGameLogic13ActivePlayersE], 1
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], eax
mov dword ptr ds:[_ZN10CGameLogic24NumAfterDeathStartPointsE], eax
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], al
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], eax
mov dword ptr ds:[_ZN10CGameLogic20nPrintFocusHelpTimerE], eax
mov dword ptr ds:[_ZN10CGameLogic22nPrintFocusHelpCounterE], eax
mov byte ptr ds:[_ZN10CGameLogic22bScriptCoopGameGoingOnE], al
ret
db 090h,090h,090h
.text ends
end
