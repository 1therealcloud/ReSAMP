.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6930f0:byte
public _eh_unwind_6930f0_0
public _eh_handler_6930f0
.text segment byte public use32 'CODE'
_eh_unwind_6930f0_0:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_handler_6930f0:
mov eax, offset _eh_funcinfo_6930f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
