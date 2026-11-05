.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CTaskManager14FindTaskByTypeEii
public loc_6817e4
public loc_6817f5
public loc_681802
public loc_681803
.text segment byte public use32 'CODE'
_ZNK12CTaskManager14FindTaskByTypeEii:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx + eax*4]
push edi
xor edi, edi
test esi, esi
je short loc_681803
push ebx
mov ebx, dword ptr [esp + 014h]
loc_6817e4:
test edi, edi
jne short loc_681802
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, ebx
jne short loc_6817f5
mov edi, esi
loc_6817f5:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov esi, eax
test esi, esi
jne short loc_6817e4
loc_681802:
pop ebx
loc_681803:
mov eax, edi
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
