.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN7CDarkel18ResetOnPlayerDeathEv:near
extern _ZN9CGangWars10EndGangWarEb:near
extern _ZN9CMessages13AddBigMessageEPtjt:near
extern aDead:byte
public _ZN11CPlayerInfo10KillPlayerEv
public loc_56e5cb
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo10KillPlayerEv:
mov al, byte ptr [ecx + 0DCh]
test al, al
jne short loc_56e5cb
mov byte ptr [ecx + 0DCh], 1
call near ptr _ZN7CDarkel18ResetOnPlayerDeathEv
push offset aDead
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 2
push 0FA0h
push eax
call near ptr _ZN9CMessages13AddBigMessageEPtjt
push 03F800000h
push 087h
call near ptr _ZN6CStats13IncrementStatEtf
push 0
call near ptr _ZN9CGangWars10EndGangWarEb
add esp, 018h
loc_56e5cb:
ret
db 090h,090h,090h,090h
.text ends
end
