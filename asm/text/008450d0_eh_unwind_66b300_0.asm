.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedToChase__dtor:near
extern CEventPedToFlee__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66b300:byte
public _eh_unwind_66b300_0
public _eh_unwind_66b300_1
public _eh_handler_66b300
.text segment byte public use32 'CODE'
_eh_unwind_66b300_0:
lea ecx, [ebp - 01Ch]
jmp near ptr CEventPedToChase__dtor
_eh_unwind_66b300_1:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventPedToFlee__dtor
_eh_handler_66b300:
mov eax, offset _eh_funcinfo_66b300
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
