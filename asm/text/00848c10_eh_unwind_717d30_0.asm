.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_717d30:byte
public _eh_unwind_717d30_0
public _eh_unwind_717d30_1
public _eh_handler_717d30
.text segment byte public use32 'CODE'
_eh_unwind_717d30_0:
mov eax, dword ptr [ebp - 058h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_717d30_1:
mov eax, dword ptr [ebp - 058h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_717d30:
mov eax, offset _eh_funcinfo_717d30
jmp near ptr ___CxxFrameHandler
.text ends
end
