.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_96914e:byte
public _?TimeToSwitchTrafficLightToYellow
public loc_49d366
public loc_49d38b
public loc_49d38e
.text segment byte public use32 'CODE'
_?TimeToSwitchTrafficLightToYellow:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_49d366
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 9
and al, 2
or al, 1
ret
loc_49d366:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
jne short loc_49d38b
mov al, byte ptr ds:[unk_96914e]
test al, al
jne short loc_49d38b
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 1
and eax, 03FFFh
cmp eax, 01388h
jae short loc_49d38e
loc_49d38b:
xor al, al
ret
loc_49d38e:
cmp eax, 01770h
setae al
inc al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
