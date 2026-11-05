.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6aab50:byte
public _eh_unwind_6aab50_0
public _eh_unwind_6aab50_1
public _eh_handler_6aab50
.text segment byte public use32 'CODE'
_eh_unwind_6aab50_0:
lea ecx, [ebp - 084h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6aab50_1:
lea ecx, [ebp - 0100h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6aab50:
mov eax, offset _eh_funcinfo_6aab50
jmp near ptr ___CxxFrameHandler
.text ends
end
