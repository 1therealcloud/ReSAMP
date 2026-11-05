.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_60d790:byte
public _eh_unwind_60d790_0
public _eh_handler_60d790
.text segment byte public use32 'CODE'
_eh_unwind_60d790_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_handler_60d790:
mov eax, offset _eh_funcinfo_60d790
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
