.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__dtor:near
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85B2E0__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4b9ff0:byte
public _eh_unwind_4b9ff0_0
public _eh_unwind_4b9ff0_1
public _eh_unwind_4b9ff0_2
public _eh_unwind_4b9ff0_3
public _eh_unwind_4b9ff0_4
public _eh_unwind_4b9ff0_5
public _eh_unwind_4b9ff0_6
public _eh_unwind_4b9ff0_7
public _eh_unwind_4b9ff0_8
public _eh_unwind_4b9ff0_9
public _eh_unwind_4b9ff0_10
public _eh_unwind_4b9ff0_11
public _eh_unwind_4b9ff0_12
public _eh_unwind_4b9ff0_13
public _eh_handler_4b9ff0
.text segment byte public use32 'CODE'
_eh_unwind_4b9ff0_0:
lea ecx, [ebp - 08Ch]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_4b9ff0_1:
lea ecx, [ebp - 050h]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_4b9ff0_2:
lea ecx, [ebp - 0ACh]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_4b9ff0_3:
lea ecx, [ebp - 050h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_4b9ff0_4:
lea ecx, [ebp - 050h]
jmp near ptr _CEvent_85B2E0__destructor
_eh_unwind_4b9ff0_5:
mov eax, dword ptr [ebp - 0C0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_6:
mov eax, dword ptr [ebp - 0C0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_7:
mov eax, dword ptr [ebp - 0C0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_8:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_9:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_10:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_11:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_4b9ff0_12:
lea ecx, [ebp - 0ACh]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_4b9ff0_13:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventDraggedOutCar__dtor
_eh_handler_4b9ff0:
mov eax, offset _eh_funcinfo_4b9ff0
jmp near ptr ___CxxFrameHandler
.text ends
end
