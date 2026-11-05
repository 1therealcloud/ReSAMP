.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoVehicle__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_603720:byte
public _eh_unwind_603720_0
public _eh_handler_603720
.text segment byte public use32 'CODE'
_eh_unwind_603720_0:
lea ecx, [ebp - 028h]
jmp near ptr CEventPotentialWalkIntoVehicle__dtor
_eh_handler_603720:
mov eax, offset _eh_funcinfo_603720
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
