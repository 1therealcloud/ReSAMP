.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN23CEventCopCarBeingStolenD2Ev:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64b950:byte
public _eh_unwind_64b950_0
public _eh_unwind_64b950_1
public _eh_unwind_64b950_2
public _eh_unwind_64b950_3
public _eh_unwind_64b950_4
public _eh_unwind_64b950_5
public _eh_handler_64b950
.text segment byte public use32 'CODE'
_eh_unwind_64b950_0:
lea ecx, [ebp - 038h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_64b950_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_64b950_2:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_64b950_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_64b950_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_64b950_5:
lea ecx, [ebp - 020h]
jmp near ptr _ZN23CEventCopCarBeingStolenD2Ev
_eh_handler_64b950:
mov eax, offset _eh_funcinfo_64b950
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
