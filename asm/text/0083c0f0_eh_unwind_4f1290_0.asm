.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4f1290:byte
public _eh_unwind_4f1290_0
public _eh_unwind_4f1290_1
public _eh_handler_4f1290
.text segment byte public use32 'CODE'
_eh_unwind_4f1290_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_unwind_4f1290_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_handler_4f1290:
mov eax, offset _eh_funcinfo_4f1290
jmp near ptr ___CxxFrameHandler
.text ends
end
