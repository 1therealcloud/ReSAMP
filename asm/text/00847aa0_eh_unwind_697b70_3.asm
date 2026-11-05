.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_697b70:byte
public _eh_unwind_697b70_3
public _eh_unwind_697b70_0
public _eh_unwind_697b70_5
public _eh_unwind_697b70_1
public _eh_unwind_697b70_2
public _eh_unwind_697b70_6
public _eh_unwind_697b70_4
public _eh_handler_697b70
.text segment byte public use32 'CODE'
_eh_unwind_697b70_3:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_0:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_5:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_697b70_4:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_697b70:
mov eax, offset _eh_funcinfo_697b70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
