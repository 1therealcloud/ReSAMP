.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ff550:byte
public _eh_unwind_5ff550_0
public _eh_handler_5ff550
.text segment byte public use32 'CODE'
_eh_unwind_5ff550_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_handler_5ff550:
mov eax, offset _eh_funcinfo_5ff550
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
