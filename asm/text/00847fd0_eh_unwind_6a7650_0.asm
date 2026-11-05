.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_8710D0__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6a7650:byte
public _eh_unwind_6a7650_0
public _eh_handler_6a7650
.text segment byte public use32 'CODE'
_eh_unwind_6a7650_0:
lea ecx, [ebp - 02Ch]
jmp near ptr _CEvent_8710D0__destructor
_eh_handler_6a7650:
mov eax, offset _eh_funcinfo_6a7650
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
