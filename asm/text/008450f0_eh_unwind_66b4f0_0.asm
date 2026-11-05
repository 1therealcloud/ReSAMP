.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CEventVehicleToStealD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66b4f0:byte
public _eh_unwind_66b4f0_0
public _eh_handler_66b4f0
.text segment byte public use32 'CODE'
_eh_unwind_66b4f0_0:
lea ecx, [ebp - 01Ch]
jmp near ptr _ZN20CEventVehicleToStealD2Ev
_eh_handler_66b4f0:
mov eax, offset _eh_funcinfo_66b4f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
