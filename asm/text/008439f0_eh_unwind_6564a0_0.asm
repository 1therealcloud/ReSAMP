.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85AFA8__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6564a0:byte
public _eh_unwind_6564a0_0
public _eh_unwind_6564a0_1
public _eh_unwind_6564a0_2
public _eh_handler_6564a0
.text segment byte public use32 'CODE'
_eh_unwind_6564a0_0:
lea ecx, [ebp - 064h]
jmp near ptr _CEvent_85AFA8__destructor
_eh_unwind_6564a0_1:
lea ecx, [ebp - 078h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6564a0_2:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_6564a0:
mov eax, offset _eh_funcinfo_6564a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
