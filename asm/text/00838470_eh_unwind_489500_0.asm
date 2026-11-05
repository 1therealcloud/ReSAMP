.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_489500:byte
public _eh_unwind_489500_0
public _eh_handler_489500
.text segment byte public use32 'CODE'
_eh_unwind_489500_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CTaskSimpleCarSetPedInVehicle__dtor
_eh_handler_489500:
mov eax, offset _eh_funcinfo_489500
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
