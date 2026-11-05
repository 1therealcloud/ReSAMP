.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager11AddSubTasksEP5CTask:near
public _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
public loc_681b7f
public loc_681b93
public loc_681bb9
public loc_681bc1
.text segment byte public use32 'CODE'
_ZN12CTaskManager16SetTaskSecondaryEP5CTaski:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
mov ecx, dword ptr [esi + edi*4 + 014h]
cmp ecx, ebx
je short loc_681bc1
test ecx, ecx
je short loc_681b7f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_681b7f:
push ebx
mov ecx, esi
mov dword ptr [esi + edi*4 + 014h], ebx
call near ptr _ZN12CTaskManager11AddSubTasksEP5CTask
mov eax, dword ptr [esi + edi*4 + 014h]
test eax, eax
je short loc_681bc1
loc_681b93:
mov edx, dword ptr [eax]
mov ecx, eax
mov ebx, eax
call dword ptr [edx + 8]
test eax, eax
jne short loc_681b93
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 0Ch]
test al, al
jne short loc_681bc1
mov ecx, dword ptr [esi + edi*4 + 014h]
test ecx, ecx
je short loc_681bb9
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681bb9:
mov dword ptr [esi + edi*4 + 014h], 0
loc_681bc1:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
