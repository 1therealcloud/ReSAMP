.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E518:byte
extern _eh_handler_638f20:near
public CTask_86E284__m24
public loc_638f47
public loc_638f4d
public loc_638faf
.text segment byte public use32 'CODE'
CTask_86E284__m24:
push -1
push offset _eh_handler_638f20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov al, byte ptr [ecx + 0Ch]
test al, al
push esi
push edi
je short loc_638f47
mov eax, dword ptr [ecx + 010h]
mov edi, dword ptr [eax + 4]
jmp short loc_638f4d
loc_638f47:
mov ecx, dword ptr [ecx + 010h]
mov edi, dword ptr [ecx + 014h]
loc_638f4d:
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_638faf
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
pop edi
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_638faf:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
