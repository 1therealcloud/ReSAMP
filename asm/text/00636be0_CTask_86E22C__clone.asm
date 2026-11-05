.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E22C:byte
extern _eh_handler_636be0:near
public CTask_86E22C__clone
public loc_636c5b
.text segment byte public use32 'CODE'
CTask_86E22C__clone:
push -1
push offset _eh_handler_636be0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebp
push esi
push edi
push 028h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebp, ebp
cmp esi, ebp
mov dword ptr [esp + 018h], ebp
je short loc_636c5b
push ebx
mov bl, byte ptr [edi + 010h]
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov byte ptr [esi + 010h], bl
pop ebx
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi + 014h], ebp
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 020h], ebp
mov dword ptr [esi], offset __vt__CTask_86E22C
mov dword ptr [esi + 01Ch], 0C8h
mov dword ptr [esi + 024h], 0FFFFFFFFh
mov eax, esi
pop esi
pop ebp
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_636c5b:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebp
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
