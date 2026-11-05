.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleOnFire__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6f1770:byte
public _eh_unwind_6f1770_0
public _eh_handler_6f1770
.text segment byte public use32 'CODE'
_eh_unwind_6f1770_0:
lea ecx, [ebp - 024h]
jmp near ptr CEventVehicleOnFire__dtor
_eh_handler_6f1770:
mov eax, offset _eh_funcinfo_6f1770
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
