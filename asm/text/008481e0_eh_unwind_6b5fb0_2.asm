.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85B2E0__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6b5fb0:byte
public _eh_unwind_6b5fb0_2
public _eh_unwind_6b5fb0_0
public _eh_unwind_6b5fb0_1
public _eh_unwind_6b5fb0_5
public _eh_unwind_6b5fb0_3
public _eh_unwind_6b5fb0_4
public _eh_handler_6b5fb0
.text segment byte public use32 'CODE'
_eh_unwind_6b5fb0_2:
lea ecx, [ebp - 08Ch]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b5fb0_0:
lea ecx, [ebp - 0A0h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6b5fb0_1:
lea ecx, [ebp - 08Ch]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_6b5fb0_5:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6b5fb0_3:
lea ecx, [ebp - 0A0h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6b5fb0_4:
lea ecx, [ebp - 08Ch]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_6b5fb0:
mov eax, offset _eh_funcinfo_6b5fb0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
