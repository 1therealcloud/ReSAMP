.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern CTaskSimpleCarCloseDoorFromOutside__dtor:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_63a730:byte
public _eh_unwind_63a730_0
public _eh_unwind_63a730_1
public _eh_unwind_63a730_2
public _eh_handler_63a730
.text segment byte public use32 'CODE'
_eh_unwind_63a730_0:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_unwind_63a730_1:
lea ecx, [ebp - 048h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_63a730_2:
lea ecx, [ebp - 048h]
jmp near ptr CTaskSimpleCarCloseDoorFromOutside__dtor
_eh_handler_63a730:
mov eax, offset _eh_funcinfo_63a730
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
