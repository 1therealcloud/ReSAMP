.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6a9d70:byte
public _eh_unwind_6a9d70_0
public _eh_unwind_6a9d70_1
public _eh_handler_6a9d70
.text segment byte public use32 'CODE'
_eh_unwind_6a9d70_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6a9d70_1:
lea ecx, [ebp - 0CCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6a9d70:
mov eax, offset _eh_funcinfo_6a9d70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
