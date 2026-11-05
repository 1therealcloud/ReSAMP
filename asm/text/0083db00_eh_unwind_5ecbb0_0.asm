.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ecbb0:byte
extern sub_4f3ba0:near
public _eh_unwind_5ecbb0_0
public _eh_handler_5ecbb0
.text segment byte public use32 'CODE'
_eh_unwind_5ecbb0_0:
lea ecx, [ebp - 050h]
jmp near ptr sub_4f3ba0
_eh_handler_5ecbb0:
mov eax, offset _eh_funcinfo_5ecbb0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
