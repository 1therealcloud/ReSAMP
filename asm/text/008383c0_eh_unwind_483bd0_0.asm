.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicledlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_483bd0:byte
public _eh_unwind_483bd0_0
public _eh_unwind_483bd0_1
public _eh_unwind_483bd0_2
public _eh_unwind_483bd0_3
public _eh_unwind_483bd0_4
public _eh_unwind_483bd0_5
public _eh_unwind_483bd0_6
public _eh_unwind_483bd0_7
public _eh_handler_483bd0
.text segment byte public use32 'CODE'
_eh_unwind_483bd0_0:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_1:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_2:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_3:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_4:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_5:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_6:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_483bd0_7:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_handler_483bd0:
mov eax, offset _eh_funcinfo_483bd0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
