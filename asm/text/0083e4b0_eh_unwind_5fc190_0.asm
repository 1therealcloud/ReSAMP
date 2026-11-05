.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fc190:byte
extern sub_5fb990:near
public _eh_unwind_5fc190_0
public _eh_handler_5fc190
.text segment byte public use32 'CODE'
_eh_unwind_5fc190_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 8
jmp near ptr sub_5fb990
_eh_handler_5fc190:
mov eax, offset _eh_funcinfo_5fc190
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
