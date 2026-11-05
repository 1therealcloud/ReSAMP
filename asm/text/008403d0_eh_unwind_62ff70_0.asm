.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85ADC0__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_62ff70:byte
public _eh_unwind_62ff70_0
public _eh_handler_62ff70
.text segment byte public use32 'CODE'
_eh_unwind_62ff70_0:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_85ADC0__destructor
_eh_handler_62ff70:
mov eax, offset _eh_funcinfo_62ff70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
