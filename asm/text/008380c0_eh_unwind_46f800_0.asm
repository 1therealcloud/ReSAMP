.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_46f800:byte
public _eh_unwind_46f800_0
public _eh_unwind_46f800_5
public _eh_unwind_46f800_29
public _eh_unwind_46f800_42
public _eh_handler_46f800
.text segment byte public use32 'CODE'
_eh_unwind_46f800_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_46f800_5:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46f800_29:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46f800_42:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_46f800:
mov eax, offset _eh_funcinfo_46f800
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
