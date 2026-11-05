.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicledlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6c6520:byte
public _eh_unwind_6c6520_0
public _eh_unwind_6c6520_1
public _eh_handler_6c6520
.text segment byte public use32 'CODE'
_eh_unwind_6c6520_0:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_6c6520_1:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_handler_6c6520:
mov eax, offset _eh_funcinfo_6c6520
jmp near ptr ___CxxFrameHandler
.text ends
end
