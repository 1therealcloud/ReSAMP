.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TaskAllocatorPool__release:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fb470:byte
public _eh_unwind_5fb470_0
public _eh_handler_5fb470
.text segment byte public use32 'CODE'
_eh_unwind_5fb470_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _TaskAllocatorPool__release
pop ecx
ret
_eh_handler_5fb470:
mov eax, offset _eh_funcinfo_5fb470
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
