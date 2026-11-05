.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic9SkipStateE:byte
public _ZN10CGameLogic30IsSkipWaitingForScriptToFadeInEv
public loc_4416d6
.text segment byte public use32 'CODE'
_ZN10CGameLogic30IsSkipWaitingForScriptToFadeInEv:
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 5
jne short loc_4416d6
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], 0
mov al, 1
ret
loc_4416d6:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
