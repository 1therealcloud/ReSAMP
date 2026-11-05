.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_614210:byte
public _eh_unwind_614210_0
public _eh_handler_614210
.text segment byte public use32 'CODE'
_eh_unwind_614210_0:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventAttractor__dtor
_eh_handler_614210:
mov eax, offset _eh_funcinfo_614210
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
