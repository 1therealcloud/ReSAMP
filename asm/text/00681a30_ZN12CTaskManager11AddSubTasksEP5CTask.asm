.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager14SetNextSubTaskEP5CTask:near
public _ZN12CTaskManager11AddSubTasksEP5CTask
public loc_681a40
public loc_681a66
public loc_681a71
public loc_681a77
public loc_681a78
.text segment byte public use32 'CODE'
_ZN12CTaskManager11AddSubTasksEP5CTask:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov ebx, ecx
je short loc_681a78
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_681a40:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
test al, al
jne short loc_681a77
mov eax, dword ptr [ebx + 02Ch]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov edi, eax
test edi, edi
je short loc_681a66
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 01Ch]
jmp short loc_681a71
loc_681a66:
mov eax, dword ptr [esi + 4]
push eax
mov ecx, ebx
call near ptr _ZN12CTaskManager14SetNextSubTaskEP5CTask
loc_681a71:
test edi, edi
mov esi, edi
jne short loc_681a40
loc_681a77:
pop edi
loc_681a78:
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
