.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNodedlEPv:near
extern _ZdlPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4113f0:byte
public _eh_unwind_4113f0_0
public _eh_unwind_4113f0_1
public _eh_handler_4113f0
.text segment byte public use32 'CODE'
_eh_unwind_4113f0_0:
mov eax, dword ptr [ebp - 020h]
push eax
call near ptr _ZdlPv
pop ecx
ret
_eh_unwind_4113f0_1:
mov eax, dword ptr [ebp - 020h]
push eax
call near ptr _ZN13CQuadTreeNodedlEPv
pop ecx
ret
_eh_handler_4113f0:
mov eax, offset _eh_funcinfo_4113f0
jmp near ptr ___CxxFrameHandler
.text ends
end
