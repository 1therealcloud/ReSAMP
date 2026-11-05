.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic22bScriptCoopGameGoingOnE:byte
public _ZN10CGameLogic23IsScriptCoopGameGoingOnEv
.text segment byte public use32 'CODE'
_ZN10CGameLogic23IsScriptCoopGameGoingOnEv:
mov al, byte ptr ds:[_ZN10CGameLogic22bScriptCoopGameGoingOnE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
