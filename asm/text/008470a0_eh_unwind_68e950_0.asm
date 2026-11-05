.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_68e950:byte
public _eh_unwind_68e950_0
public _eh_unwind_68e950_1
public _eh_unwind_68e950_6
public _eh_unwind_68e950_7
public _eh_unwind_68e950_8
public _eh_unwind_68e950_10
public _eh_unwind_68e950_2
public _eh_unwind_68e950_3
public _eh_unwind_68e950_4
public _eh_unwind_68e950_9
public _eh_unwind_68e950_5
public _eh_handler_68e950
.text segment byte public use32 'CODE'
_eh_unwind_68e950_0:
lea ecx, [ebp - 024h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_68e950_1:
mov eax, dword ptr [ebp - 044h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_7:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_8:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_10:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_2:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_3:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_9:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68e950_5:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_68e950:
mov eax, offset _eh_funcinfo_68e950
jmp near ptr ___CxxFrameHandler
.text ends
end
