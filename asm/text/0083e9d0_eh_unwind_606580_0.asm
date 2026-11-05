.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoPed__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_606580:byte
public _eh_unwind_606580_0
public _eh_handler_606580
.text segment byte public use32 'CODE'
_eh_unwind_606580_0:
lea ecx, [ebp - 034h]
jmp near ptr CEventPotentialWalkIntoPed__dtor
_eh_handler_606580:
mov eax, offset _eh_funcinfo_606580
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
