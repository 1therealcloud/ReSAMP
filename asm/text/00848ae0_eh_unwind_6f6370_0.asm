.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6f6370:byte
public _eh_unwind_6f6370_0
public _eh_unwind_6f6370_1
public _eh_unwind_6f6370_2
public _eh_handler_6f6370
.text segment byte public use32 'CODE'
_eh_unwind_6f6370_0:
lea ecx, [ebp - 080h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6f6370_1:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_unwind_6f6370_2:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_handler_6f6370:
mov eax, offset _eh_funcinfo_6f6370
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
