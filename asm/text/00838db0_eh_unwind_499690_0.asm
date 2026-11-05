.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_499690:byte
public _eh_unwind_499690_0
public _eh_handler_499690
.text segment byte public use32 'CODE'
_eh_unwind_499690_0:
mov eax, dword ptr [ebp - 048h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_handler_499690:
mov eax, offset _eh_funcinfo_499690
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
