.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_43b0f0:byte
public _eh_unwind_43b0f0_0
public _eh_unwind_43b0f0_1
public _eh_unwind_43b0f0_2
public _eh_unwind_43b0f0_3
public _eh_unwind_43b0f0_4
public _eh_unwind_43b0f0_5
public _eh_unwind_43b0f0_6
public _eh_unwind_43b0f0_7
public _eh_unwind_43b0f0_8
public _eh_unwind_43b0f0_9
public _eh_unwind_43b0f0_10
public _eh_unwind_43b0f0_11
public _eh_handler_43b0f0
.text segment byte public use32 'CODE'
_eh_unwind_43b0f0_0:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_1:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_2:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_3:
lea ecx, [ebp - 090h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_43b0f0_4:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_5:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_6:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_7:
lea ecx, [ebp - 090h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_43b0f0_8:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_9:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_10:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43b0f0_11:
lea ecx, [ebp - 078h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_43b0f0:
mov eax, offset _eh_funcinfo_43b0f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
