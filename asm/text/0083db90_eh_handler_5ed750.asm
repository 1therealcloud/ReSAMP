.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ed750:byte
public _eh_handler_5ed750
.text segment byte public use32 'CODE'
_eh_handler_5ed750:
mov eax, offset _eh_funcinfo_5ed750
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
