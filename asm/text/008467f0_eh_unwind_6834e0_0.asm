.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDeadPed__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6834e0:byte
public _eh_unwind_6834e0_0
public _eh_handler_6834e0
.text segment byte public use32 'CODE'
_eh_unwind_6834e0_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventDeadPed__dtor
_eh_handler_6834e0:
mov eax, offset _eh_funcinfo_6834e0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
