.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_439c70:byte
public _eh_unwind_439c70_0
public _eh_handler_439c70
.text segment byte public use32 'CODE'
_eh_unwind_439c70_0:
lea ecx, [ebp - 024h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_handler_439c70:
mov eax, offset _eh_funcinfo_439c70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
