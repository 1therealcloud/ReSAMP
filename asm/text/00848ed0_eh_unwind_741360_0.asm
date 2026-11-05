.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShot__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_741360:byte
public _eh_unwind_741360_0
public _eh_handler_741360
.text segment byte public use32 'CODE'
_eh_unwind_741360_0:
lea ecx, [ebp - 040h]
jmp near ptr CEventGunShot__dtor
_eh_handler_741360:
mov eax, offset _eh_funcinfo_741360
jmp near ptr ___CxxFrameHandler
.text ends
end
