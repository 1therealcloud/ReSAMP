.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86FD50__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fab60:byte
public _eh_unwind_5fab60_0
public _eh_unwind_5fab60_1
public _eh_handler_5fab60
.text segment byte public use32 'CODE'
_eh_unwind_5fab60_0:
lea ecx, [ebp - 040h]
jmp near ptr _CTask_86FD50__destructor
_eh_unwind_5fab60_1:
lea ecx, [ebp - 0D4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5fab60:
mov eax, offset _eh_funcinfo_5fab60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
