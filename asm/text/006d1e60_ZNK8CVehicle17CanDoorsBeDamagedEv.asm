.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle17CanDoorsBeDamagedEv
public loc_6d1e77
.text segment byte public use32 'CODE'
_ZNK8CVehicle17CanDoorsBeDamagedEv:
mov eax, dword ptr [ecx + 04F8h]
test eax, eax
je short loc_6d1e77
cmp eax, 1
je short loc_6d1e77
cmp eax, 7
je short loc_6d1e77
xor al, al
ret
loc_6d1e77:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
