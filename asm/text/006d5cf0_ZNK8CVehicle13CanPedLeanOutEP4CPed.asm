.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle13CanPedLeanOutEP4CPed
public loc_6d5d1e
public loc_6d5d26
public loc_6d5d5e
.text segment byte public use32 'CODE'
_ZNK8CVehicle13CanPedLeanOutEP4CPed:
mov eax, dword ptr [ecx + 0384h]
movzx eax, byte ptr [eax + 0DEh]
add eax, 058h
cmp eax, 065h
jne short loc_6d5d26
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr [ecx + 0464h]
je short loc_6d5d1e
cmp eax, dword ptr [ecx + 0460h]
je short loc_6d5d1e
xor eax, eax
ret 4
loc_6d5d1e:
mov eax, 1
ret 4
loc_6d5d26:
cmp eax, 066h
je short loc_6d5d5e
cmp eax, 067h
je short loc_6d5d5e
cmp eax, 068h
je short loc_6d5d5e
cmp eax, 069h
je short loc_6d5d5e
cmp eax, 06Ah
je short loc_6d5d5e
mov ecx, dword ptr [ecx + 0594h]
cmp ecx, 3
je short loc_6d5d5e
cmp ecx, 4
je short loc_6d5d5e
cmp ecx, 6
je short loc_6d5d5e
cmp ecx, 5
je short loc_6d5d5e
mov al, 1
ret 4
loc_6d5d5e:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
