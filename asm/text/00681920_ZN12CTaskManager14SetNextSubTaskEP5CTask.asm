.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager11AddSubTasksEP5CTask:near
public _ZN12CTaskManager14SetNextSubTaskEP5CTask
public loc_681930
public loc_681956
public loc_681965
.text segment byte public use32 'CODE'
_ZN12CTaskManager14SetNextSubTaskEP5CTask:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov ebx, ecx
je short loc_681965
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_681930:
mov ecx, dword ptr [ebx + 02Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 020h]
mov edi, eax
test edi, edi
mov ecx, esi
jne short loc_681956
mov edx, dword ptr [esi]
push eax
call dword ptr [edx + 01Ch]
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_681930
pop edi
pop esi
pop ebx
ret 4
loc_681956:
mov eax, dword ptr [esi]
push edi
call dword ptr [eax + 01Ch]
push edi
mov ecx, ebx
call near ptr _ZN12CTaskManager11AddSubTasksEP5CTask
pop edi
loc_681965:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
