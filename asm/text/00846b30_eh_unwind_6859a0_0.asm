.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN16CEventGunAimedAtD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6859a0:byte
public _eh_unwind_6859a0_0
public _eh_unwind_6859a0_3
public _eh_unwind_6859a0_1
public _eh_unwind_6859a0_2
public _eh_unwind_6859a0_4
public _eh_unwind_6859a0_5
public _eh_unwind_6859a0_7
public _eh_unwind_6859a0_6
public _eh_unwind_6859a0_8
public _eh_unwind_6859a0_9
public _eh_unwind_6859a0_10
public _eh_unwind_6859a0_11
public _eh_unwind_6859a0_12
public _eh_handler_6859a0
.text segment byte public use32 'CODE'
_eh_unwind_6859a0_0:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_3:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_1:
lea ecx, [ebp - 074h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_6859a0_2:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_6859a0_4:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_5:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_7:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_6:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_8:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_6859a0_9:
lea ecx, [ebp - 074h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_6859a0_10:
lea ecx, [ebp - 074h]
jmp near ptr _ZN16CEventGunAimedAtD2Ev
_eh_unwind_6859a0_11:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6859a0_12:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_6859a0:
mov eax, offset _eh_funcinfo_6859a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
