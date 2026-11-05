.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6355e0:byte
public _eh_unwind_6355e0_0
public _eh_handler_6355e0
.text segment byte public use32 'CODE'
_eh_unwind_6355e0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_handler_6355e0:
mov eax, offset _eh_funcinfo_6355e0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
