.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAcquaintancePedRespect__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_672700:byte
public _eh_unwind_672700_0
public _eh_handler_672700
.text segment byte public use32 'CODE'
_eh_unwind_672700_0:
lea ecx, [ebp - 024h]
jmp near ptr CEventAcquaintancePedRespect__dtor
_eh_handler_672700:
mov eax, offset _eh_funcinfo_672700
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
