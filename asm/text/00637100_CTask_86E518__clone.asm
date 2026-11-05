.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E518:byte
extern _eh_handler_637100:near
public CTask_86E518__clone
public loc_637170
public loc_637172
.text segment byte public use32 'CODE'
CTask_86E518__clone:
push -1
push offset _eh_handler_637100
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push 01Ch
mov ebx, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_637170
push edi
mov edi, dword ptr [ebx + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
shl edi, 6
add edi, offset _ZN14CTaskSequences15ms_taskSequenceE
mov dword ptr [esi], offset __vt__CTask_86E518
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0FFFFFFFFh
mov dword ptr [esi + 018h], 0
inc dword ptr [edi + 03Ch]
mov eax, esi
pop edi
jmp short loc_637172
loc_637170:
xor eax, eax
loc_637172:
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [esp + 0Ch]
pop esi
mov dword ptr [eax + 014h], edx
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
