.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventStuckInAir__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_602c00:byte
public _eh_unwind_602c00_0
public _eh_handler_602c00
.text segment byte public use32 'CODE'
_eh_unwind_602c00_0:
lea ecx, [ebp - 074h]
jmp near ptr CEventStuckInAir__dtor
_eh_handler_602c00:
mov eax, offset _eh_funcinfo_602c00
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
