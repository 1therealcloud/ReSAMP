.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rwSetHierarchyRoot:near
public __rwFramePurgeClone
public loc_7f01c4
public loc_7f01de
public loc_7f01e8
public loc_7f01fc
.text segment byte public use32 'CODE'
__rwFramePurgeClone:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 4]
mov esi, dword ptr [edi + 098h]
test eax, eax
je short loc_7f01de
mov ebx, dword ptr [eax + 0A0h]
test esi, esi
mov dword ptr [edi + 0A0h], ebx
je short loc_7f01fc
loc_7f01c4:
push ebx
push esi
call near ptr _rwSetHierarchyRoot
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_7f01c4
mov eax, edi
pop edi
pop esi
pop ebx
ret
loc_7f01de:
test esi, esi
mov dword ptr [edi + 0A0h], edi
je short loc_7f01fc
loc_7f01e8:
push edi
push esi
call near ptr _rwSetHierarchyRoot
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_7f01e8
loc_7f01fc:
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
