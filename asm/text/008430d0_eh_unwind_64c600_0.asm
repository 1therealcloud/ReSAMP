.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64c600:byte
public _eh_unwind_64c600_0
public _eh_handler_64c600
.text segment byte public use32 'CODE'
_eh_unwind_64c600_0:
lea ecx, [ebp - 01Ch]
jmp near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev
_eh_handler_64c600:
mov eax, offset _eh_funcinfo_64c600
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
