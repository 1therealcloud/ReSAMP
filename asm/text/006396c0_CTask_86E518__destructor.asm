.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequence5FlushEv:near
extern __vt__CTask_86E518:byte
extern _eh_handler_6396c0:near
public _CTask_86E518__destructor
public loc_63970d
.text segment byte public use32 'CODE'
_CTask_86E518__destructor:
push -1
push offset _eh_handler_6396c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86E518
mov eax, dword ptr [esi + 0Ch]
xor ecx, ecx
cmp eax, -1
mov dword ptr [esp + 010h], ecx
je short loc_63970d
shl eax, 6
add eax, offset _ZN14CTaskSequences15ms_taskSequenceE
dec dword ptr [eax + 03Ch]
jne short loc_63970d
cmp byte ptr [eax + 038h], cl
je short loc_63970d
mov byte ptr [eax + 038h], cl
mov ecx, eax
call near ptr _ZN20CTaskComplexSequence5FlushEv
loc_63970d:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
