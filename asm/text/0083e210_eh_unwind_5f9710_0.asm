.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleWaitForMatchingLeaderAreaCodes@@UAE@XZ:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f9710:byte
public _eh_unwind_5f9710_0
public _eh_unwind_5f9710_1
public _eh_handler_5f9710
.text segment byte public use32 'CODE'
_eh_unwind_5f9710_0:
lea ecx, [ebp - 048h]
jmp near ptr ??1CTaskSimpleWaitForMatchingLeaderAreaCodes@@UAE@XZ
_eh_unwind_5f9710_1:
lea ecx, [ebp - 050h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f9710:
mov eax, offset _eh_funcinfo_5f9710
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
