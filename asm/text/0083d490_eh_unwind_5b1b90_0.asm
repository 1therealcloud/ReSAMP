.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5b1b90:byte
public _eh_unwind_5b1b90_0
public _eh_unwind_5b1b90_1
public _eh_handler_5b1b90
.text segment byte public use32 'CODE'
_eh_unwind_5b1b90_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_5b1b90_1:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_5b1b90:
mov eax, offset _eh_funcinfo_5b1b90
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
