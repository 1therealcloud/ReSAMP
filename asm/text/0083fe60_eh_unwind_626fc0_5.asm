.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_626fc0:byte
public _eh_unwind_626fc0_5
public _eh_unwind_626fc0_2
public _eh_unwind_626fc0_3
public _eh_unwind_626fc0_4
public _eh_unwind_626fc0_6
public _eh_unwind_626fc0_7
public _eh_unwind_626fc0_8
public _eh_unwind_626fc0_9
public _eh_unwind_626fc0_10
public _eh_unwind_626fc0_0
public _eh_unwind_626fc0_1
public _eh_handler_626fc0
.text segment byte public use32 'CODE'
_eh_unwind_626fc0_5:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_2:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_3:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_unwind_626fc0_4:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_6:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_7:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_8:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_9:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_10:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_0:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_626fc0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_626fc0:
mov eax, offset _eh_funcinfo_626fc0
jmp near ptr ___CxxFrameHandler
.text ends
end
