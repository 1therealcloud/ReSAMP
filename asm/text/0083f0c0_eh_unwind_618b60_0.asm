.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_618b60:byte
public _eh_unwind_618b60_0
public _eh_unwind_618b60_1
public _eh_handler_618b60
.text segment byte public use32 'CODE'
_eh_unwind_618b60_0:
mov eax, dword ptr [ebp + 024h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_618b60_1:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_618b60:
mov eax, offset _eh_funcinfo_618b60
jmp near ptr ___CxxFrameHandler
.text ends
end
