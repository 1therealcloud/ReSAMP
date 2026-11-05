.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_444530:byte
public _eh_unwind_444530_2
public _eh_unwind_444530_3
public _eh_unwind_444530_4
public _eh_unwind_444530_5
public _eh_unwind_444530_6
public _eh_unwind_444530_7
public _eh_unwind_444530_0
public _eh_unwind_444530_1
public _eh_handler_444530
.text segment byte public use32 'CODE'
_eh_unwind_444530_2:
mov eax, dword ptr [ebp - 070h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444530_3:
lea ecx, [ebp - 06Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_444530_4:
mov eax, dword ptr [ebp - 070h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444530_5:
lea ecx, [ebp - 054h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_444530_6:
mov eax, dword ptr [ebp - 070h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444530_7:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_444530_0:
mov eax, dword ptr [ebp - 070h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444530_1:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_444530:
mov eax, offset _eh_funcinfo_444530
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
