.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_680c60:byte
public _eh_unwind_680c60_0
public _eh_handler_680c60
.text segment byte public use32 'CODE'
_eh_unwind_680c60_0:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_handler_680c60:
mov eax, offset _eh_funcinfo_680c60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
