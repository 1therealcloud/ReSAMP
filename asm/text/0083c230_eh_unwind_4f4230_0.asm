.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4f4230:byte
extern sub_822e2f:near
public _eh_unwind_4f4230_0
public _eh_handler_4f4230
.text segment byte public use32 'CODE'
_eh_unwind_4f4230_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr sub_822e2f
_eh_handler_4f4230:
mov eax, offset _eh_funcinfo_4f4230
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
