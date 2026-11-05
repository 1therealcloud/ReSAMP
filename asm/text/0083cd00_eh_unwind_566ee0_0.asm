.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_566ee0:byte
public _eh_unwind_566ee0_0
public _eh_handler_566ee0
.text segment byte public use32 'CODE'
_eh_unwind_566ee0_0:
lea ecx, [ebp - 0110h]
jmp near ptr _ZN9CColModelD2Ev
_eh_handler_566ee0:
mov eax, offset _eh_funcinfo_566ee0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
