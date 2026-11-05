.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN7CDarkel18ResetOnPlayerDeathEv:near
extern _ZN9CGangWars10EndGangWarEb:near
public _ZN11CPlayerInfo12ArrestPlayerEv
public loc_56e606
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo12ArrestPlayerEv:
mov al, byte ptr [ecx + 0DCh]
test al, al
jne short loc_56e606
mov byte ptr [ecx + 0DCh], 2
mov byte ptr [ecx + 0154h], 0
call near ptr _ZN7CDarkel18ResetOnPlayerDeathEv
push 03F800000h
push 085h
call near ptr _ZN6CStats13IncrementStatEtf
push 0
call near ptr _ZN9CGangWars10EndGangWarEb
add esp, 0Ch
loc_56e606:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
