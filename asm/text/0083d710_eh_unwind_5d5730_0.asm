.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5d5730:byte
extern sub_5d28b0:near
public _eh_unwind_5d5730_0
public _eh_handler_5d5730
.text segment byte public use32 'CODE'
_eh_unwind_5d5730_0:
lea ecx, [ebp - 0198h]
jmp near ptr sub_5d28b0
_eh_handler_5d5730:
mov eax, offset _eh_funcinfo_5d5730
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
