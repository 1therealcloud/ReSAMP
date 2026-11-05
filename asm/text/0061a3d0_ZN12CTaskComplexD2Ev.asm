.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV12CTaskComplex:byte
extern _ZTV5CTask:byte
extern _eh_handler_61a3d0:near
public _ZN12CTaskComplexD2Ev
public loc_61a408
.text segment byte public use32 'CODE'
_ZN12CTaskComplexD2Ev:
push -1
push offset _eh_handler_61a3d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV12CTaskComplex
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_61a408
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_61a408:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 8], 0
mov dword ptr [esi], offset _ZTV5CTask
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
