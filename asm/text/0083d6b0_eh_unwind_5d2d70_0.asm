.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPvi:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5d2d70:byte
public _eh_unwind_5d2d70_0
public _eh_handler_5d2d70
.text segment byte public use32 'CODE'
_eh_unwind_5d2d70_0:
mov eax, dword ptr [ebp - 018h]
push eax
mov ecx, dword ptr [ebp - 010h]
push ecx
call near ptr _ZN4CPeddlEPvi
add esp, 8
ret
_eh_handler_5d2d70:
mov eax, offset _eh_funcinfo_5d2d70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
