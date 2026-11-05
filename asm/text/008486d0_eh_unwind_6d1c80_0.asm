.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEventVehicleDiedD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6d1c80:byte
public _eh_unwind_6d1c80_0
public _eh_unwind_6d1c80_1
public _eh_handler_6d1c80
.text segment byte public use32 'CODE'
_eh_unwind_6d1c80_0:
lea ecx, [ebp - 034h]
jmp near ptr _ZN17CEventVehicleDiedD2Ev
_eh_unwind_6d1c80_1:
lea ecx, [ebp - 020h]
jmp near ptr _ZN17CEventVehicleDiedD2Ev
_eh_handler_6d1c80:
mov eax, offset _eh_funcinfo_6d1c80
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
