.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld7PlayersE:byte
extern unk_b7cf28:byte
public _ZN10CGameLogic17IsCoopGameGoingOnEv
public loc_4413a8
.text segment byte public use32 'CODE'
_ZN10CGameLogic17IsCoopGameGoingOnEv:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
test eax, eax
je short loc_4413a8
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je short loc_4413a8
mov eax, 1
ret
loc_4413a8:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
