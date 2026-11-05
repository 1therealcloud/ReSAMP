.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandlerD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4c4220:byte
public _eh_unwind_4c4220_0
public _eh_handler_4c4220
.text segment byte public use32 'CODE'
_eh_unwind_4c4220_0:
lea ecx, [ebp - 040h]
jmp near ptr _ZN13CEventHandlerD2Ev
_eh_handler_4c4220:
mov eax, offset _eh_funcinfo_4c4220
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
