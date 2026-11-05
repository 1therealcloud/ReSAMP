.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_43ffd0:byte
public _eh_unwind_43ffd0_0
public _eh_unwind_43ffd0_1
public _eh_unwind_43ffd0_2
public _eh_unwind_43ffd0_3
public _eh_unwind_43ffd0_4
public _eh_unwind_43ffd0_5
public _eh_handler_43ffd0
.text segment byte public use32 'CODE'
_eh_unwind_43ffd0_0:
mov eax, dword ptr [ebp - 098h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43ffd0_1:
lea ecx, [ebp - 078h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_43ffd0_2:
mov eax, dword ptr [ebp - 07Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43ffd0_3:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_43ffd0_4:
mov eax, dword ptr [ebp - 098h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_43ffd0_5:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_43ffd0:
mov eax, offset _eh_funcinfo_43ffd0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
