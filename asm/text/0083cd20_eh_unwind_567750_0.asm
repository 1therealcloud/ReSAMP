.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85B2E0__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_567750:byte
public _eh_unwind_567750_0
public _eh_unwind_567750_1
public _eh_unwind_567750_2
public _eh_unwind_567750_3
public _eh_unwind_567750_4
public _eh_handler_567750
.text segment byte public use32 'CODE'
_eh_unwind_567750_0:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_567750_1:
lea ecx, [ebp - 0158h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_567750_2:
lea ecx, [ebp - 0D8h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_567750_3:
lea ecx, [ebp - 0144h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_567750_4:
lea ecx, [ebp - 011Ch]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_567750:
mov eax, offset _eh_funcinfo_567750
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
