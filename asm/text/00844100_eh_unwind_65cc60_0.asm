.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_65cc60:byte
public _eh_unwind_65cc60_0
public _eh_handler_65cc60
.text segment byte public use32 'CODE'
_eh_unwind_65cc60_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr CTaskComplexSmartFleeEntity__dtor
_eh_handler_65cc60:
mov eax, offset _eh_funcinfo_65cc60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
