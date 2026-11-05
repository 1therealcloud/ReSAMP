.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5a2070:byte
public _eh_unwind_5a2070_0
public _eh_unwind_5a2070_1
public _eh_handler_5a2070
.text segment byte public use32 'CODE'
_eh_unwind_5a2070_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_5a2070_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_5a2070:
mov eax, offset _eh_funcinfo_5a2070
jmp near ptr ___CxxFrameHandler
.text ends
end
