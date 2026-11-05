.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fc9b0:byte
public _eh_unwind_5fc9b0_0
public _eh_unwind_5fc9b0_1
public _eh_handler_5fc9b0
.text segment byte public use32 'CODE'
_eh_unwind_5fc9b0_0:
mov eax, dword ptr [ebp - 078h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5fc9b0_1:
mov eax, dword ptr [ebp - 078h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5fc9b0:
mov eax, offset _eh_funcinfo_5fc9b0
jmp near ptr ___CxxFrameHandler
.text ends
end
