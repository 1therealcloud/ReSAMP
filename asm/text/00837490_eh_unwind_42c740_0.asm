.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_42c740:byte
public _eh_unwind_42c740_0
public _eh_handler_42c740
.text segment byte public use32 'CODE'
_eh_unwind_42c740_0:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_42c740:
mov eax, offset _eh_funcinfo_42c740
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
