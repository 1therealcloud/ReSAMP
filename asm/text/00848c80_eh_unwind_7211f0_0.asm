.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_7211f0:byte
public _eh_unwind_7211f0_0
public _eh_unwind_7211f0_1
public _eh_unwind_7211f0_2
public _eh_unwind_7211f0_3
public _eh_handler_7211f0
.text segment byte public use32 'CODE'
_eh_unwind_7211f0_0:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_7211f0_1:
lea ecx, [ebp - 0144h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_7211f0_2:
lea ecx, [ebp - 0FCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_7211f0_3:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_7211f0:
mov eax, offset _eh_funcinfo_7211f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
