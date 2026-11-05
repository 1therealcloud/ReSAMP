.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_96914e:byte
public _?TimeToSwitchTrafficLightToGreen
public loc_49d3b6
public loc_49d3de
public loc_49d3e5
public loc_49d3e8
.text segment byte public use32 'CODE'
_?TimeToSwitchTrafficLightToGreen:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je short loc_49d3b6
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 9
and al, 2
or al, 1
ret
loc_49d3b6:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
jne short loc_49d3e5
mov al, byte ptr ds:[unk_96914e]
test al, al
jne short loc_49d3e5
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 1
and eax, 03FFFh
cmp eax, 01770h
jae short loc_49d3de
mov al, 2
ret
loc_49d3de:
cmp eax, 02AF8h
jae short loc_49d3e8
loc_49d3e5:
xor al, al
ret
loc_49d3e8:
cmp eax, 02EE0h
setae al
inc al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
