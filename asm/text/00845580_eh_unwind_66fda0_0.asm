.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B070__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66fda0:byte
public _eh_unwind_66fda0_0
public _eh_unwind_66fda0_1
public _eh_handler_66fda0
.text segment byte public use32 'CODE'
_eh_unwind_66fda0_0:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_85B070__destructor
_eh_unwind_66fda0_1:
lea ecx, [ebp - 034h]
jmp near ptr _CEvent_85B070__destructor
_eh_handler_66fda0:
mov eax, offset _eh_funcinfo_66fda0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
