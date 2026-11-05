.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__dtor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fa130:byte
public _eh_unwind_5fa130_0
public _eh_unwind_5fa130_1
public _eh_handler_5fa130
.text segment byte public use32 'CODE'
_eh_unwind_5fa130_0:
lea ecx, [ebp - 050h]
jmp near ptr CTaskComplexSmartFleeEntity__dtor
_eh_unwind_5fa130_1:
lea ecx, [ebp - 058h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fa130:
mov eax, offset _eh_funcinfo_5fa130
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
