.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionData4CopyERKS_:near
public _ZN9CColModelaSERKS_
public loc_40f800
.text segment byte public use32 'CODE'
_ZN9CColModelaSERKS_:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, ecx
push esi
lea ecx, [eax + 018h]
mov esi, dword ptr [ecx]
lea edx, [ebx + 018h]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [ecx + 8]
mov dword ptr [edx + 8], esi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
push edi
mov ecx, 6
mov esi, eax
mov edi, ebx
rep movsd
mov ecx, dword ptr [ebx + 02Ch]
test ecx, ecx
je short loc_40f800
mov edx, dword ptr [eax + 02Ch]
push edx
call near ptr _ZN14CCollisionData4CopyERKS_
loc_40f800:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
