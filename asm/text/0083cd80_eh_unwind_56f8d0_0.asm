.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_56f8d0:byte
public _eh_unwind_56f8d0_0
public _eh_unwind_56f8d0_1
public _eh_unwind_56f8d0_2
public _eh_unwind_56f8d0_3
public _eh_unwind_56f8d0_5
public _eh_unwind_56f8d0_6
public _eh_unwind_56f8d0_4
public _eh_unwind_56f8d0_7
public _eh_handler_56f8d0
.text segment byte public use32 'CODE'
_eh_unwind_56f8d0_0:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_1:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_2:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_3:
lea ecx, [ebp - 030h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_56f8d0_5:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_6:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_4:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_56f8d0_7:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_56f8d0:
mov eax, offset _eh_funcinfo_56f8d0
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end
