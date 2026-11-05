.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetCaps:near
public _IsEnvirinmentMappingSupprted
public loc_5d89b5
public loc_5d89b8
.text segment byte public use32 'CODE'
_IsEnvirinmentMappingSupprted:
call near ptr _RwD3D9GetCaps
cmp dword ptr [eax + 094h], 1
jle short loc_5d89b5
mov edx, dword ptr [eax + 098h]
mov ecx, dword ptr [eax + 090h]
cmp edx, 2
push ebx
sbb bl, bl
mov edx, ecx
shr edx, 018h
shr ecx, 0Dh
inc bl
and dl, 1
and cl, 1
test bl, bl
pop ebx
jne short loc_5d89b8
loc_5d89b5:
xor eax, eax
ret
loc_5d89b8:
test cl, cl
je short loc_5d89b5
test dl, dl
je short loc_5d89b5
mov eax, dword ptr [eax + 038h]
shr eax, 9
movzx eax, al
and eax, 1
ret
db 090h,090h,090h
.text ends
end
