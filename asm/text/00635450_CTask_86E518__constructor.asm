.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern __vt__CTask_86E518:byte
public CTask_86E518__constructor
.text segment byte public use32 'CODE'
CTask_86E518__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0Ch], eax
xor ecx, ecx
shl eax, 6
add eax, offset _ZN14CTaskSequences15ms_taskSequenceE
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi], offset __vt__CTask_86E518
mov dword ptr [esi + 014h], 0FFFFFFFFh
inc dword ptr [eax + 03Ch]
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
