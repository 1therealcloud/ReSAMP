.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_8211fd:byte
extern sub_4f3ba0:near
public _eh_unwind_8211fd_0
public _eh_handler_8211fd
.text segment byte public use32 'CODE'
_eh_unwind_8211fd_0:
lea ecx, [ebp - 028h]
jmp near ptr sub_4f3ba0
_eh_handler_8211fd:
mov eax, offset _eh_funcinfo_8211fd
jmp near ptr ___CxxFrameHandler
.text ends
end
