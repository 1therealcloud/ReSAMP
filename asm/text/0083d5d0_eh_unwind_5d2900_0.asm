.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5d2900:byte
extern j_dummy_59ACD0_0:near
public _eh_unwind_5d2900_0
public _eh_handler_5d2900
.text segment byte public use32 'CODE'
_eh_unwind_5d2900_0:
lea ecx, [ebp - 074h]
jmp near ptr j_dummy_59ACD0_0
_eh_handler_5d2900:
mov eax, offset _eh_funcinfo_5d2900
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
