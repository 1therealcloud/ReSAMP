.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleFightD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6637c0:byte
public _eh_unwind_6637c0_0
public _eh_unwind_6637c0_1
public _eh_unwind_6637c0_2
public _eh_unwind_6637c0_3
public _eh_unwind_6637c0_4
public _eh_unwind_6637c0_5
public _eh_unwind_6637c0_6
public _eh_unwind_6637c0_7
public _eh_unwind_6637c0_8
public _eh_unwind_6637c0_9
public _eh_unwind_6637c0_10
public _eh_handler_6637c0
.text segment byte public use32 'CODE'
_eh_unwind_6637c0_0:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_1:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_2:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_3:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_4:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_5:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_6:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_7:
mov eax, dword ptr [ebp - 098h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_8:
mov eax, dword ptr [ebp - 0A0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6637c0_9:
lea ecx, [ebp - 07Ch]
jmp near ptr _ZN16CTaskSimpleFightD2Ev
_eh_unwind_6637c0_10:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_handler_6637c0:
mov eax, offset _eh_funcinfo_6637c0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
