.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventSeenPanickedPed__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_65c780:byte
public _eh_unwind_65c780_0
public _eh_handler_65c780
.text segment byte public use32 'CODE'
_eh_unwind_65c780_0:
lea ecx, [ebp - 024h]
jmp near ptr CEventSeenPanickedPed__dtor
_eh_handler_65c780:
mov eax, offset _eh_funcinfo_65c780
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
