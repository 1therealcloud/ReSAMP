.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6240b0:byte
public _eh_unwind_6240b0_0
public _eh_unwind_6240b0_1
public _eh_unwind_6240b0_2
public _eh_handler_6240b0
.text segment byte public use32 'CODE'
_eh_unwind_6240b0_0:
lea ecx, [ebp - 094h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6240b0_1:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6240b0_2:
lea ecx, [ebp - 0108h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_handler_6240b0:
mov eax, offset _eh_funcinfo_6240b0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
