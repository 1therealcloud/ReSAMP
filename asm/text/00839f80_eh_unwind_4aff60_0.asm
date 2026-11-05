.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4aff60:byte
public _eh_unwind_4aff60_0
public _eh_handler_4aff60
.text segment byte public use32 'CODE'
_eh_unwind_4aff60_0:
lea ecx, [ebp - 024h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_handler_4aff60:
mov eax, offset _eh_funcinfo_4aff60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
