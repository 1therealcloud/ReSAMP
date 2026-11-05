.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10ListItem_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4aa260:byte
extern sub_4a9f60:near
public _eh_unwind_4aa260_0
public _eh_unwind_4aa260_1
public _eh_handler_4aa260
.text segment byte public use32 'CODE'
_eh_unwind_4aa260_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN10ListItem_cD2Ev
_eh_unwind_4aa260_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 07Ch
jmp near ptr sub_4a9f60
_eh_handler_4aa260:
mov eax, offset _eh_funcinfo_4aa260
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
