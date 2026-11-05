.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_664380:byte
public _eh_unwind_664380_0
public _eh_handler_664380
.text segment byte public use32 'CODE'
_eh_unwind_664380_0:
mov eax, dword ptr [ebp - 014h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_664380:
mov eax, offset _eh_funcinfo_664380
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
