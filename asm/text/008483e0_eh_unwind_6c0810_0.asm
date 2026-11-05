.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6c0810:byte
public _eh_unwind_6c0810_0
public _eh_unwind_6c0810_1
public _eh_unwind_6c0810_2
public _eh_handler_6c0810
.text segment byte public use32 'CODE'
_eh_unwind_6c0810_0:
lea ecx, [ebp - 016Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6c0810_1:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6c0810_2:
lea ecx, [ebp - 094h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6c0810:
mov eax, offset _eh_funcinfo_6c0810
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
