.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_7819ca:byte
public _eh_handler_7819ca
.text segment byte public use32 'CODE'
_eh_handler_7819ca:
mov eax, offset _eh_funcinfo_7819ca
jmp near ptr ___CxxFrameHandler
.text ends
end
