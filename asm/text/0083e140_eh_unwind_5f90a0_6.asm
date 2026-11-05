.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E7A4__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexLeaveCarD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f90a0:byte
public _eh_unwind_5f90a0_6
public _eh_unwind_5f90a0_7
public _eh_unwind_5f90a0_8
public _eh_unwind_5f90a0_9
public _eh_unwind_5f90a0_10
public _eh_unwind_5f90a0_11
public _eh_unwind_5f90a0_0
public _eh_unwind_5f90a0_1
public _eh_unwind_5f90a0_2
public _eh_unwind_5f90a0_3
public _eh_unwind_5f90a0_4
public _eh_unwind_5f90a0_5
public _eh_handler_5f90a0
.text segment byte public use32 'CODE'
_eh_unwind_5f90a0_6:
lea ecx, [ebp - 0C0h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f90a0_7:
mov eax, dword ptr [ebp - 0F4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f90a0_8:
mov eax, dword ptr [ebp - 0F4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f90a0_9:
lea ecx, [ebp - 0E8h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f90a0_10:
lea ecx, [ebp - 040h]
jmp near ptr _ZN20CTaskComplexLeaveCarD2Ev
_eh_unwind_5f90a0_11:
lea ecx, [ebp - 0E0h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f90a0_0:
lea ecx, [ebp - 080h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f90a0_1:
mov eax, dword ptr [ebp - 0F4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f90a0_2:
mov eax, dword ptr [ebp - 0F4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f90a0_3:
lea ecx, [ebp - 0F0h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f90a0_4:
lea ecx, [ebp - 0D0h]
jmp near ptr CTask_86E7A4__destructor
_eh_unwind_5f90a0_5:
lea ecx, [ebp - 0D8h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f90a0:
mov eax, offset _eh_funcinfo_5f90a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
