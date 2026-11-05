.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5e2530:byte
public _eh_unwind_5e2530_0
public _eh_unwind_5e2530_1
public _eh_unwind_5e2530_2
public _eh_unwind_5e2530_3
public _eh_handler_5e2530
.text segment byte public use32 'CODE'
_eh_unwind_5e2530_0:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_5e2530_1:
lea ecx, [ebp - 0E4h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_5e2530_2:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_5e2530_3:
lea ecx, [ebp - 0E4h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_handler_5e2530:
mov eax, offset _eh_funcinfo_5e2530
jmp near ptr ___CxxFrameHandler
.text ends
end
