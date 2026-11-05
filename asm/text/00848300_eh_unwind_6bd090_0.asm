.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6bd090:byte
public _eh_unwind_6bd090_0
public _eh_unwind_6bd090_1
public _eh_unwind_6bd090_2
public _eh_handler_6bd090
.text segment byte public use32 'CODE'
_eh_unwind_6bd090_0:
lea ecx, [ebp - 0190h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6bd090_1:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6bd090_2:
lea ecx, [ebp - 094h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6bd090:
mov eax, offset _eh_funcinfo_6bd090
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
