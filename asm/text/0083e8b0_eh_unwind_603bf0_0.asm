.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventSexyPed__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_603bf0:byte
public _eh_unwind_603bf0_0
public _eh_handler_603bf0
.text segment byte public use32 'CODE'
_eh_unwind_603bf0_0:
lea ecx, [ebp - 03Ch]
jmp near ptr CEventSexyPed__dtor
_eh_handler_603bf0:
mov eax, offset _eh_funcinfo_603bf0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
