.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z:near
extern __SEH_epilog:near
extern __try:near
extern unk_888308:byte
public ___CxxCallUnwindDtor
public loc_827277
.text segment byte public use32 'CODE'
___CxxCallUnwindDtor:
push 8
push offset unk_888308
call near ptr __try
and dword ptr [ebp - 4], 0
mov ecx, dword ptr [ebp + 0Ch]
call dword ptr [ebp + 8]
jmp short loc_827277
mov eax, dword ptr [ebp - 014h]
call near ptr ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z
ret
mov esp, dword ptr [ebp - 018h]
loc_827277:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __SEH_epilog
ret
.text ends
end
