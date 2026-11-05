.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4f4a20:byte
extern sub_4f4030:near
public _eh_unwind_4f4a20_0
public _eh_handler_4f4a20
.text segment byte public use32 'CODE'
_eh_unwind_4f4a20_0:
lea ecx, [ebp - 01Ch]
jmp near ptr sub_4f4030
_eh_handler_4f4a20:
mov eax, offset _eh_funcinfo_4f4a20
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
