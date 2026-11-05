.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicledlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_42b7d0:byte
public _eh_unwind_42b7d0_0
public _eh_handler_42b7d0
.text segment byte public use32 'CODE'
_eh_unwind_42b7d0_0:
mov eax, dword ptr [ebp - 068h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_handler_42b7d0:
mov eax, offset _eh_funcinfo_42b7d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
