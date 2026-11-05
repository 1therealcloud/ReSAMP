.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_48b590:byte
public _eh_unwind_48b590_0
public _eh_unwind_48b590_1
public _eh_unwind_48b590_2
public _eh_handler_48b590
.text segment byte public use32 'CODE'
_eh_unwind_48b590_0:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_48b590_1:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_48b590_2:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_48b590:
mov eax, offset _eh_funcinfo_48b590
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
