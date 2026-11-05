.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f0360:byte
public _eh_unwind_5f0360_0
public _eh_unwind_5f0360_1
public _eh_unwind_5f0360_2
public _eh_unwind_5f0360_3
public _eh_handler_5f0360
.text segment byte public use32 'CODE'
_eh_unwind_5f0360_0:
lea ecx, [ebp - 020h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_5f0360_1:
lea ecx, [ebp - 064h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_5f0360_2:
lea ecx, [ebp - 020h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_5f0360_3:
lea ecx, [ebp - 064h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_5f0360:
mov eax, offset _eh_funcinfo_5f0360
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
