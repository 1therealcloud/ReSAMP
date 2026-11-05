.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAcquaintancePedDislike__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_670100:byte
public _eh_unwind_670100_0
public _eh_handler_670100
.text segment byte public use32 'CODE'
_eh_unwind_670100_0:
lea ecx, [ebp - 030h]
jmp near ptr CEventAcquaintancePedDislike__dtor
_eh_handler_670100:
mov eax, offset _eh_funcinfo_670100
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
