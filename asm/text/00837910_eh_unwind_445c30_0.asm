.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_445c30:byte
public _eh_unwind_445c30_0
public _eh_handler_445c30
.text segment byte public use32 'CODE'
_eh_unwind_445c30_0:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_445c30:
mov eax, offset _eh_funcinfo_445c30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
