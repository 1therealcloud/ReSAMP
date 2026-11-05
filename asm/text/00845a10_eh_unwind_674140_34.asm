.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_674140:byte
public _eh_unwind_674140_34
public _eh_unwind_674140_11
public _eh_unwind_674140_12
public _eh_unwind_674140_13
public _eh_unwind_674140_14
public _eh_unwind_674140_15
public _eh_unwind_674140_16
public _eh_unwind_674140_22
public _eh_unwind_674140_27
public _eh_unwind_674140_1
public _eh_handler_674140
.text segment byte public use32 'CODE'
_eh_unwind_674140_34:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_11:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_12:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_13:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_14:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_15:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_16:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_22:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_27:
mov eax, dword ptr [ebp - 01Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_674140_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_674140:
mov eax, offset _eh_funcinfo_674140
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
