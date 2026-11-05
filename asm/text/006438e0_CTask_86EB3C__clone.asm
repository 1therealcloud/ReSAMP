.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86EB3C:byte
extern _eh_handler_6438e0:near
public CTask_86EB3C__clone
public loc_643934
.text segment byte public use32 'CODE'
CTask_86EB3C__clone:
push -1
push offset _eh_handler_6438e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 050h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_643934
push ebx
mov ebx, dword ptr [edi + 01Ch]
push eax
push eax
push 1
push eax
mov eax, dword ptr [edi + 0Ch]
push eax
mov ecx, esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi], offset __vt__CTask_86EB3C
mov eax, esi
pop ebx
loc_643934:
mov ecx, dword ptr [edi + 024h]
mov dword ptr [eax + 024h], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
