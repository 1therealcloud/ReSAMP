.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleOnFire__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6a7090:byte
public _eh_unwind_6a7090_0
public _eh_handler_6a7090
.text segment byte public use32 'CODE'
_eh_unwind_6a7090_0:
lea ecx, [ebp - 058h]
jmp near ptr CEventVehicleOnFire__dtor
_eh_handler_6a7090:
mov eax, offset _eh_funcinfo_6a7090
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
