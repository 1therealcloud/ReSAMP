.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_42c2b0:byte
public _eh_unwind_42c2b0_0
public _eh_unwind_42c2b0_1
public _eh_handler_42c2b0
.text segment byte public use32 'CODE'
_eh_unwind_42c2b0_0:
mov eax, dword ptr [ebp - 098h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_42c2b0_1:
lea ecx, [ebp - 080h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_handler_42c2b0:
mov eax, offset _eh_funcinfo_42c2b0
jmp near ptr ___CxxFrameHandler
.text ends
end
