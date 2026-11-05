.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDanger__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6b0690:byte
public _eh_unwind_6b0690_0
public _eh_handler_6b0690
.text segment byte public use32 'CODE'
_eh_unwind_6b0690_0:
lea ecx, [ebp - 054h]
jmp near ptr CEventDanger__dtor
_eh_handler_6b0690:
mov eax, offset _eh_funcinfo_6b0690
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
