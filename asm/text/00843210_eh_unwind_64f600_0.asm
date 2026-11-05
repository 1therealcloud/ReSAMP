.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64f600:byte
public _eh_unwind_64f600_0
public _eh_handler_64f600
.text segment byte public use32 'CODE'
_eh_unwind_64f600_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventDraggedOutCar__dtor
_eh_handler_64f600:
mov eax, offset _eh_funcinfo_64f600
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
