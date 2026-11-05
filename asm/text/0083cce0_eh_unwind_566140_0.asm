.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN9CColModelD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_566140:byte
public _eh_unwind_566140_0
public _eh_unwind_566140_1
public _eh_handler_566140
.text segment byte public use32 'CODE'
_eh_unwind_566140_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_566140_1:
lea ecx, [ebp - 0C8h]
jmp near ptr _ZN9CColModelD2Ev
_eh_handler_566140:
mov eax, offset _eh_funcinfo_566140
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
