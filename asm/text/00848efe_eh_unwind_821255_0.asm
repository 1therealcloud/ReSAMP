.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_821255:byte
extern sub_4f3ba0:near
public _eh_unwind_821255_0
public _eh_handler_821255
.text segment byte public use32 'CODE'
_eh_unwind_821255_0:
lea ecx, [ebp - 028h]
jmp near ptr sub_4f3ba0
_eh_handler_821255:
mov eax, offset _eh_funcinfo_821255
jmp near ptr ___CxxFrameHandler
.text ends
end
