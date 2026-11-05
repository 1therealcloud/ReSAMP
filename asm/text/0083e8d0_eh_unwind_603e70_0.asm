.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventFireNearby__dtor:near
extern CEventPotentialWalkIntoFire__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_603e70:byte
public _eh_unwind_603e70_0
public _eh_unwind_603e70_1
public _eh_handler_603e70
.text segment byte public use32 'CODE'
_eh_unwind_603e70_0:
lea ecx, [ebp - 058h]
jmp near ptr CEventFireNearby__dtor
_eh_unwind_603e70_1:
lea ecx, [ebp - 038h]
jmp near ptr CEventPotentialWalkIntoFire__dtor
_eh_handler_603e70:
mov eax, offset _eh_funcinfo_603e70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
