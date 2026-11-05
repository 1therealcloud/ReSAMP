.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarCloseDoorFromOutside__dtor:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_641100:byte
public _eh_unwind_641100_0
public _eh_unwind_641100_1
public _eh_handler_641100
.text segment byte public use32 'CODE'
_eh_unwind_641100_0:
lea ecx, [ebp - 054h]
jmp near ptr CTaskSimpleCarCloseDoorFromOutside__dtor
_eh_unwind_641100_1:
lea ecx, [ebp - 06Ch]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_handler_641100:
mov eax, offset _eh_funcinfo_641100
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
