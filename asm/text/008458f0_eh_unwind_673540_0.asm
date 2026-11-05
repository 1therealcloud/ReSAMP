.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_673540:byte
public _eh_unwind_673540_0
public _eh_unwind_673540_5
public _eh_unwind_673540_29
public _eh_unwind_673540_42
public _eh_handler_673540
.text segment byte public use32 'CODE'
_eh_unwind_673540_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_673540_5:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_673540_29:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_673540_42:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_673540:
mov eax, offset _eh_funcinfo_673540
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
