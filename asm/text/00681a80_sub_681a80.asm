.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager11AddSubTasksEP5CTask:near
public sub_681a80
public loc_681a90
public loc_681ac9
public loc_681ae8
public loc_681aea
.text segment byte public use32 'CODE'
sub_681a80:
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov ebp, ecx
je short loc_681aea
push ebx
push edi
mov edi, edi
loc_681a90:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
test al, al
jne short loc_681ae8
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov ecx, dword ptr [ebp + 02Ch]
mov edi, eax
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 028h]
mov ebx, eax
cmp edi, ebx
jne short loc_681ac9
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov esi, eax
test esi, esi
jne short loc_681a90
pop edi
pop ebx
pop esi
pop ebp
ret 4
loc_681ac9:
mov ecx, dword ptr [ebp + 02Ch]
mov eax, dword ptr [edi]
push 0
push 1
push ecx
mov ecx, edi
call dword ptr [eax + 018h]
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [edx + 01Ch]
push ebx
mov ecx, ebp
call near ptr _ZN12CTaskManager11AddSubTasksEP5CTask
loc_681ae8:
pop edi
pop ebx
loc_681aea:
pop esi
pop ebp
ret 4
db 090h
.text ends
end
