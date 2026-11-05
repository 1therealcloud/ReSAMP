.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_54d690:byte
public _eh_unwind_54d690_0
public _eh_unwind_54d690_1
public _eh_handler_54d690
.text segment byte public use32 'CODE'
_eh_unwind_54d690_0:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_54d690_1:
lea ecx, [ebp - 094h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_54d690:
mov eax, offset _eh_funcinfo_54d690
jmp near ptr ___CxxFrameHandler
.text ends
end
