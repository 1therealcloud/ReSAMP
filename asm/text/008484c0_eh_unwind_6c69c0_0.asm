.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6c69c0:byte
public _eh_unwind_6c69c0_0
public _eh_unwind_6c69c0_1
public _eh_unwind_6c69c0_2
public _eh_unwind_6c69c0_3
public _eh_handler_6c69c0
.text segment byte public use32 'CODE'
_eh_unwind_6c69c0_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6c69c0_1:
mov eax, dword ptr [ebp - 08Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6c69c0_2:
mov eax, dword ptr [ebp - 08Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6c69c0_3:
mov eax, dword ptr [ebp - 08Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_6c69c0:
mov eax, offset _eh_funcinfo_6c69c0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
