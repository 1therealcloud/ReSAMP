.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_667d60:byte
public _eh_unwind_667d60_0
public _eh_handler_667d60
.text segment byte public use32 'CODE'
_eh_unwind_667d60_0:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_handler_667d60:
mov eax, offset _eh_funcinfo_667d60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
