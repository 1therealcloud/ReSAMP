.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DD74__destructor:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_470a90:byte
public _eh_unwind_470a90_0
public _eh_unwind_470a90_1
public _eh_unwind_470a90_2
public _eh_unwind_470a90_3
public _eh_unwind_470a90_4
public _eh_unwind_470a90_5
public _eh_handler_470a90
.text segment byte public use32 'CODE'
_eh_unwind_470a90_0:
mov eax, dword ptr [ebp - 0160h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_470a90_1:
mov eax, dword ptr [ebp - 0160h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_470a90_2:
lea ecx, [ebp - 0120h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_470a90_3:
mov eax, dword ptr [ebp - 0160h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_470a90_4:
lea ecx, [ebp - 0120h]
jmp near ptr CTask_86DD74__destructor
_eh_unwind_470a90_5:
mov eax, dword ptr [ebp - 0160h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_470a90:
mov eax, offset _eh_funcinfo_470a90
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
