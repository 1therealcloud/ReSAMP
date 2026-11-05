.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5fd330:byte
public _eh_unwind_5fd330_0
public _eh_unwind_5fd330_1
public _eh_handler_5fd330
.text segment byte public use32 'CODE'
_eh_unwind_5fd330_0:
mov eax, dword ptr [ebp - 074h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5fd330_1:
mov eax, dword ptr [ebp - 06Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5fd330:
mov eax, offset _eh_funcinfo_5fd330
jmp near ptr ___CxxFrameHandler
.text ends
end
