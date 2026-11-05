.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_68dc60:byte
public _eh_unwind_68dc60_0
public _eh_unwind_68dc60_1
public _eh_unwind_68dc60_10
public _eh_unwind_68dc60_11
public _eh_unwind_68dc60_12
public _eh_unwind_68dc60_13
public _eh_unwind_68dc60_26
public _eh_unwind_68dc60_32
public _eh_unwind_68dc60_41
public _eh_unwind_68dc60_47
public _eh_handler_68dc60
.text segment byte public use32 'CODE'
_eh_unwind_68dc60_0:
lea ecx, [ebp - 03Ch]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_68dc60_1:
lea ecx, [ebp - 03Ch]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_68dc60_10:
mov eax, dword ptr [ebp - 044h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_11:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_12:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_13:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_26:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_32:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_41:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_68dc60_47:
lea ecx, [ebp - 024h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_handler_68dc60:
mov eax, offset _eh_funcinfo_68dc60
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end
