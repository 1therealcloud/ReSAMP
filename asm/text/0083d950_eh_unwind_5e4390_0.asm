.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5e4390:byte
public _eh_unwind_5e4390_0
public _eh_unwind_5e4390_1
public _eh_handler_5e4390
.text segment byte public use32 'CODE'
_eh_unwind_5e4390_0:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_5e4390_1:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5e4390:
mov eax, offset _eh_funcinfo_5e4390
jmp near ptr ___CxxFrameHandler
.text ends
end
