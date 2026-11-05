.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_550080:byte
public _eh_unwind_550080_0
public _eh_handler_550080
.text segment byte public use32 'CODE'
_eh_unwind_550080_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_handler_550080:
mov eax, offset _eh_funcinfo_550080
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
