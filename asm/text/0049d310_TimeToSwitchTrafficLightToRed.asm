.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_96914e:byte
public _?TimeToSwitchTrafficLightToRed
public loc_49d319
public loc_49d31c
public loc_49d33b
.text segment byte public use32 'CODE'
_?TimeToSwitchTrafficLightToRed:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_49d31c
loc_49d319:
xor al, al
ret
loc_49d31c:
mov al, byte ptr ds:[unk_96914e]
test al, al
jne short loc_49d319
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 1
and eax, 03FFFh
cmp eax, 01770h
jae short loc_49d33b
mov al, 2
ret
loc_49d33b:
cmp eax, 02AF8h
jb short loc_49d319
cmp eax, 02EE0h
setae al
inc al
ret
db 090h,090h,090h
.text ends
end
