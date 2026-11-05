.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B0F8__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66afd0:byte
public _eh_unwind_66afd0_0
public _eh_handler_66afd0
.text segment byte public use32 'CODE'
_eh_unwind_66afd0_0:
lea ecx, [ebp - 01Ch]
jmp near ptr _CEvent_85B0F8__destructor
_eh_handler_66afd0:
mov eax, offset _eh_funcinfo_66afd0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
