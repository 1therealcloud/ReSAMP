.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_870290:byte
extern _eh_handler_6756c0:near
public CTask_870290__clone
public loc_67571e
.text segment byte public use32 'CODE'
CTask_870290__clone:
push -1
push offset _eh_handler_6756c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_67571e
push ebx
mov bl, byte ptr [edi + 014h]
push ebp
mov ebp, dword ptr [edi + 010h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
xor eax, eax
mov dword ptr [esi + 010h], ebp
pop ebp
mov byte ptr [esi + 014h], bl
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset __vt__CTask_870290
mov eax, esi
pop ebx
loc_67571e:
mov ecx, dword ptr [edi + 018h]
mov dword ptr [eax + 018h], ecx
mov edx, dword ptr [edi + 01Ch]
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr [eax + 01Ch], edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
