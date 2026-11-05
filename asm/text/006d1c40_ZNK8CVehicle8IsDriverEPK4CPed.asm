.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle8IsDriverEPK4CPed
public loc_6d1c4d
.text segment byte public use32 'CODE'
_ZNK8CVehicle8IsDriverEPK4CPed:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_6d1c4d
xor al, al
ret 4
loc_6d1c4d:
cmp eax, dword ptr [ecx + 0460h]
sete al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
