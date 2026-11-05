.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F7F0__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65d030:near
public CTaskComplexFleeAnyMeans__clone
public loc_65d0a0
.text segment byte public use32 'CODE'
CTaskComplexFleeAnyMeans__clone:
push -1
push offset _eh_handler_65d030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 054h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65d0a0
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 04Ch]
push edx
mov edx, dword ptr [esi + 048h]
push ecx
mov ecx, dword ptr [esi + 044h]
push edx
mov edx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 020h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 040h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86F7F0__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_65d0a0:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
