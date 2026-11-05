.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_698110:byte
public _eh_unwind_698110_0
public _eh_unwind_698110_1
public _eh_handler_698110
.text segment byte public use32 'CODE'
_eh_unwind_698110_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_698110_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_698110:
mov eax, offset _eh_funcinfo_698110
jmp near ptr ___CxxFrameHandler
.text ends
end
