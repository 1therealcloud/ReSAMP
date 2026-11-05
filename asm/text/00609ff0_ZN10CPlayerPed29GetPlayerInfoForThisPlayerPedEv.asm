.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld7PlayersE:byte
public _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
public loc_609ff7
public loc_60a00d
.text segment byte public use32 'CODE'
_ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:
xor eax, eax
mov edx, offset _ZN6CWorld7PlayersE
loc_609ff7:
cmp dword ptr [edx], ecx
je short loc_60a00d
add edx, 0190h
inc eax
cmp edx, offset _ZN6CWorld11ms_aSectorsE
jl short loc_609ff7
xor eax, eax
ret
loc_60a00d:
imul eax, eax, 0190h
add eax, offset _ZN6CWorld7PlayersE
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
