.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_465c20:byte
public _eh_unwind_465c20_0
public _eh_handler_465c20
.text segment byte public use32 'CODE'
_eh_unwind_465c20_0:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_465c20:
mov eax, offset _eh_funcinfo_465c20
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
