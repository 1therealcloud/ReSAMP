.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEnterCar__CTaskComplexEnterCar:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86EAAC:byte
extern _eh_handler_643780:near
public CTask_86EAAC__clone
public loc_6437cc
.text segment byte public use32 'CODE'
CTask_86EAAC__clone:
push -1
push offset _eh_handler_643780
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
je short loc_6437cc
push eax
push eax
push eax
mov eax, dword ptr [edi + 0Ch]
push 1
push eax
mov ecx, esi
call near ptr CTaskComplexEnterCar__CTaskComplexEnterCar
mov dword ptr [esi], offset __vt__CTask_86EAAC
mov eax, esi
loc_6437cc:
mov ecx, dword ptr [edi + 024h]
mov dword ptr [eax + 024h], ecx
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
