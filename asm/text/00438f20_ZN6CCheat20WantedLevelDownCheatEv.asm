.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed16CheatWantedLevelEi:near
public _ZN6CCheat20WantedLevelDownCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat20WantedLevelDownCheatEv:
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed16CheatWantedLevelEi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
