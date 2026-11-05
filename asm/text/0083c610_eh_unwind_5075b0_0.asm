.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5075b0:byte
extern sub_506c40:near
public _eh_unwind_5075b0_0
public _eh_unwind_5075b0_1
public _eh_handler_5075b0
.text segment byte public use32 'CODE'
_eh_unwind_5075b0_0:
mov ecx, dword ptr [ebp - 014h]
jmp near ptr sub_506c40
_eh_unwind_5075b0_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_5075b0:
mov eax, offset _eh_funcinfo_5075b0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
