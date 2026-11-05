.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialGetRunOver__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_425440:byte
public _eh_unwind_425440_0
public _eh_unwind_425440_1
public _eh_handler_425440
.text segment byte public use32 'CODE'
_eh_unwind_425440_0:
lea ecx, [ebp - 03Ch]
jmp near ptr CEventPotentialGetRunOver__dtor
_eh_unwind_425440_1:
lea ecx, [ebp - 054h]
jmp near ptr CEventPotentialGetRunOver__dtor
_eh_handler_425440:
mov eax, offset _eh_funcinfo_425440
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
