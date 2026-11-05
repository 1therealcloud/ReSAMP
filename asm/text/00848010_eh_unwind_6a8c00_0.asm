.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85B2E0__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6a8c00:byte
public _eh_unwind_6a8c00_0
public _eh_unwind_6a8c00_1
public _eh_unwind_6a8c00_2
public _eh_unwind_6a8c00_3
public _eh_unwind_6a8c00_4
public _eh_unwind_6a8c00_5
public _eh_handler_6a8c00
.text segment byte public use32 'CODE'
_eh_unwind_6a8c00_0:
lea ecx, [ebp - 0A0h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6a8c00_1:
lea ecx, [ebp - 0CCh]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6a8c00_2:
lea ecx, [ebp - 0A0h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_6a8c00_3:
lea ecx, [ebp - 0A0h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_6a8c00_4:
lea ecx, [ebp - 0CCh]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6a8c00_5:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_handler_6a8c00:
mov eax, offset _eh_funcinfo_6a8c00
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
