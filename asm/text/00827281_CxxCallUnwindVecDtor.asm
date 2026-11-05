.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z:near
extern __SEH_epilog:near
extern __try:near
extern unk_888318:byte
public ___CxxCallUnwindVecDtor
public loc_8272ae
.text segment byte public use32 'CODE'
___CxxCallUnwindVecDtor:
push 8
push offset unk_888318
call near ptr __try
and dword ptr [ebp - 4], 0
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
call dword ptr [ebp + 8]
jmp short loc_8272ae
mov eax, dword ptr [ebp - 014h]
call near ptr ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z
ret
mov esp, dword ptr [ebp - 018h]
loc_8272ae:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __SEH_epilog
ret
.text ends
end
