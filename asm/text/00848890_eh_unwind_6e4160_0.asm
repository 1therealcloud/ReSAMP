.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6e4160:byte
public _eh_unwind_6e4160_0
public _eh_handler_6e4160
.text segment byte public use32 'CODE'
_eh_unwind_6e4160_0:
mov eax, dword ptr [ebp + 010h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_6e4160:
mov eax, offset _eh_funcinfo_6e4160
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
