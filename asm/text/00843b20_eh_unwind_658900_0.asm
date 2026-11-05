.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B030__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_658900:byte
public _eh_unwind_658900_0
public _eh_handler_658900
.text segment byte public use32 'CODE'
_eh_unwind_658900_0:
lea ecx, [ebp - 018h]
jmp near ptr _CEvent_85B030__destructor
_eh_handler_658900:
mov eax, offset _eh_funcinfo_658900
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
