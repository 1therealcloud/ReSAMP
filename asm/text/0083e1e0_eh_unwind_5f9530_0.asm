.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexLeaveCarD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f9530:byte
public _eh_unwind_5f9530_0
public _eh_unwind_5f9530_1
public _eh_unwind_5f9530_2
public _eh_unwind_5f9530_3
public _eh_handler_5f9530
.text segment byte public use32 'CODE'
_eh_unwind_5f9530_0:
lea ecx, [ebp - 074h]
jmp near ptr _ZN20CTaskComplexLeaveCarD2Ev
_eh_unwind_5f9530_1:
lea ecx, [ebp - 084h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f9530_2:
lea ecx, [ebp - 040h]
jmp near ptr _ZN20CTaskComplexLeaveCarD2Ev
_eh_unwind_5f9530_3:
lea ecx, [ebp - 07Ch]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f9530:
mov eax, offset _eh_funcinfo_5f9530
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
