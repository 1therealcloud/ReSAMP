.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPvi:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_45cea0:byte
public _eh_unwind_45cea0_0
public _eh_unwind_45cea0_1
public _eh_handler_45cea0
.text segment byte public use32 'CODE'
_eh_unwind_45cea0_0:
mov eax, dword ptr [ebp + 4]
shl eax, 8
push eax
mov ecx, dword ptr [ebp - 010h]
push ecx
call near ptr _ZN4CPeddlEPvi
add esp, 8
ret
_eh_unwind_45cea0_1:
mov eax, dword ptr [ebp + 4]
push eax
mov ecx, dword ptr [ebp - 010h]
push ecx
call near ptr _ZN4CPeddlEPvi
add esp, 8
ret
_eh_handler_45cea0:
mov eax, offset _eh_funcinfo_45cea0
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end
