.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_96914e:byte
public TrafficLightCheat
public loc_49d2d9
public loc_49d2dc
.text segment byte public use32 'CODE'
TrafficLightCheat:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_49d2dc
loc_49d2d9:
xor al, al
ret
loc_49d2dc:
mov al, byte ptr ds:[unk_96914e]
test al, al
jne short loc_49d2d9
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 1
and eax, 03FFFh
cmp eax, 01388h
jb short loc_49d2d9
cmp eax, 01770h
setae al
inc al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
