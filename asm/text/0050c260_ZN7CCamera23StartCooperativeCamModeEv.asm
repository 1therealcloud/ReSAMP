.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic18n2PlayerPedInFocusE:byte
public _ZN7CCamera23StartCooperativeCamModeEv
.text segment byte public use32 'CODE'
_ZN7CCamera23StartCooperativeCamModeEv:
mov byte ptr [ecx + 043h], 1
mov dword ptr ds:[_ZN10CGameLogic18n2PlayerPedInFocusE], 2
ret
db 090h
.text ends
end
