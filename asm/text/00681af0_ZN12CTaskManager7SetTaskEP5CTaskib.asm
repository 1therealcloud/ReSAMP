.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager11AddSubTasksEP5CTask:near
extern _ZN12CTaskManager15GetSimplestTaskEP5CTask:near
public _ZN12CTaskManager7SetTaskEP5CTaskib
public loc_681b08
public loc_681b19
public loc_681b46
public loc_681b4c
public loc_681b53
.text segment byte public use32 'CODE'
_ZN12CTaskManager7SetTaskEP5CTaskib:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
jne short loc_681b08
mov ecx, dword ptr [esi + edi*4]
test ecx, ecx
jne short loc_681b46
loc_681b08:
mov ecx, dword ptr [esi + edi*4]
cmp ecx, ebx
je short loc_681b53
test ecx, ecx
je short loc_681b19
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681b19:
push ebx
mov ecx, esi
mov dword ptr [esi + edi*4], ebx
call near ptr _ZN12CTaskManager11AddSubTasksEP5CTask
mov eax, dword ptr [esi + edi*4]
test eax, eax
je short loc_681b53
push eax
call near ptr _ZN12CTaskManager15GetSimplestTaskEP5CTask
mov edx, dword ptr [eax]
add esp, 4
mov ecx, eax
call dword ptr [edx + 0Ch]
test al, al
jne short loc_681b53
mov ecx, dword ptr [esi + edi*4]
test ecx, ecx
je short loc_681b4c
loc_681b46:
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_681b4c:
mov dword ptr [esi + edi*4], 0
loc_681b53:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
