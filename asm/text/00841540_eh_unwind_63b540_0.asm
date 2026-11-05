.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_63b540:byte
public _eh_unwind_63b540_0
public _eh_unwind_63b540_1
public _eh_handler_63b540
.text segment byte public use32 'CODE'
_eh_unwind_63b540_0:
lea ecx, [ebp - 044h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_63b540_1:
lea ecx, [ebp - 02Ch]
jmp near ptr CTaskSimpleCarSetPedInVehicle__dtor
_eh_handler_63b540:
mov eax, offset _eh_funcinfo_63b540
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
