.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E518:byte
extern _eh_handler_638ff0:near
public CTask_86E2B0__m24
public loc_639017
public loc_63901d
public loc_63907f
.text segment byte public use32 'CODE'
CTask_86E2B0__m24:
push -1
push offset _eh_handler_638ff0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov al, byte ptr [ecx + 0Ch]
test al, al
push esi
push edi
je short loc_639017
mov eax, dword ptr [ecx + 010h]
mov edi, dword ptr [eax + 8]
jmp short loc_63901d
loc_639017:
mov ecx, dword ptr [ecx + 010h]
mov edi, dword ptr [ecx + 018h]
loc_63901d:
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_63907f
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
loc_63907f:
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
