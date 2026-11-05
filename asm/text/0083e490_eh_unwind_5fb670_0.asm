.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN25CTaskComplexKillPedOnFootD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fb670:byte
public _eh_unwind_5fb670_0
public _eh_unwind_5fb670_1
public _eh_handler_5fb670
.text segment byte public use32 'CODE'
_eh_unwind_5fb670_0:
lea ecx, [ebp - 048h]
jmp near ptr _ZN25CTaskComplexKillPedOnFootD2Ev
_eh_unwind_5fb670_1:
lea ecx, [ebp - 050h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fb670:
mov eax, offset _eh_funcinfo_5fb670
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
