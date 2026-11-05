.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702BC:byte
extern _eh_handler_675820:near
public CTask_8702BC__clone
public loc_675879
.text segment byte public use32 'CODE'
CTask_8702BC__clone:
push -1
push offset _eh_handler_675820
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_675879
push ebx
mov bl, byte ptr [edi + 014h]
push ebp
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 010h], ebp
pop ebp
mov byte ptr [esi + 014h], bl
mov dword ptr [esi], offset __vt__CTask_8702BC
mov dword ptr [esi + 0Ch], edi
mov eax, esi
pop ebx
loc_675879:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
