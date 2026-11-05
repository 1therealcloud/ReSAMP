.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPlayerInfo20IsPlayerInRemoteModeEv
public loc_56dabd
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo20IsPlayerInRemoteModeEv:
mov eax, dword ptr [ecx + 0B0h]
test eax, eax
je short loc_56dabd
mov al, 1
ret
loc_56dabd:
mov al, byte ptr [ecx + 0DDh]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
