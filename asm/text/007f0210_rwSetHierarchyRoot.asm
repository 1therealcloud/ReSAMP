.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _rwSetHierarchyRoot
public loc_7f022a
public loc_7f023e
.text segment byte public use32 'CODE'
_rwSetHierarchyRoot:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [eax + 098h]
mov dword ptr [eax + 0A0h], edi
test esi, esi
je short loc_7f023e
loc_7f022a:
push edi
push esi
call near ptr _rwSetHierarchyRoot
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_7f022a
loc_7f023e:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
