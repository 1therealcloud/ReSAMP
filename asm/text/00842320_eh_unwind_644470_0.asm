.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventCarUndriveable__dtor:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN23CEventCopCarBeingStolenD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_644470:byte
public _eh_unwind_644470_0
public _eh_unwind_644470_1
public _eh_unwind_644470_2
public _eh_unwind_644470_3
public _eh_unwind_644470_4
public _eh_unwind_644470_5
public _eh_unwind_644470_6
public _eh_unwind_644470_7
public _eh_unwind_644470_8
public _eh_unwind_644470_9
public _eh_handler_644470
.text segment byte public use32 'CODE'
_eh_unwind_644470_0:
lea ecx, [ebp - 03Ch]
jmp near ptr CEventCarUndriveable__dtor
_eh_unwind_644470_1:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN23CEventCopCarBeingStolenD2Ev
_eh_unwind_644470_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_644470_3:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_644470_4:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_644470_5:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_644470_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_644470_7:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_644470_8:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_644470_9:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_644470:
mov eax, offset _eh_funcinfo_644470
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
