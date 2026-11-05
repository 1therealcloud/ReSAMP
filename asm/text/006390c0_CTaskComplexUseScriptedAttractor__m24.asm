.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E518:byte
extern _eh_handler_6390c0:near
extern unk_c3a020:byte
extern unk_c3ab00:byte
public CTaskComplexUseScriptedAttractor__m24
public loc_6390e6
public loc_639105
public loc_63916f
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedAttractor__m24:
push -1
push offset _eh_handler_6390c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov ecx, dword ptr [ecx + 0Ch]
push esi
mov esi, dword ptr [ecx + 4]
xor eax, eax
xor edx, edx
mov ecx, offset unk_c3ab00
loc_6390e6:
cmp ecx, esi
je short loc_639105
inc edx
add ecx, 040h
cmp edx, 040h
jl short loc_6390e6
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_639105:
push edi
mov edi, dword ptr [edx*4 + unk_c3a020]
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_63916f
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
loc_63916f:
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
