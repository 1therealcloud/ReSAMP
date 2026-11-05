.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F690:byte
extern _eh_handler_65cd70:near
extern unk_86fcb0:byte
public CTask_86F690__clone
public loc_65cdc5
.text segment byte public use32 'CODE'
CTask_86F690__clone:
push -1
push offset _eh_handler_65cd70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 028h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_65cdc5
mov ecx, dword ptr ds:[unk_86fcb0]
xor edx, edx
mov dl, byte ptr [edi + 010h]
push ecx
push eax
mov eax, dword ptr [edi + 0Ch]
mov ecx, esi
push edx
push eax
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov dword ptr [esi], offset __vt__CTask_86F690
mov eax, esi
loc_65cdc5:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
