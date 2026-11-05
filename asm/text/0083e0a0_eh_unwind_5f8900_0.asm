.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexLeaveAnyCar__dtor:near
extern CTask_86E778__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f8900:byte
public _eh_unwind_5f8900_0
public _eh_unwind_5f8900_1
public _eh_unwind_5f8900_2
public _eh_unwind_5f8900_3
public _eh_unwind_5f8900_4
public _eh_unwind_5f8900_5
public _eh_unwind_5f8900_6
public _eh_unwind_5f8900_7
public _eh_unwind_5f8900_8
public _eh_unwind_5f8900_9
public _eh_unwind_5f8900_10
public _eh_unwind_5f8900_11
public _eh_handler_5f8900
.text segment byte public use32 'CODE'
_eh_unwind_5f8900_0:
lea ecx, [ebp - 04Ch]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f8900_1:
mov eax, dword ptr [ebp - 0110h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8900_2:
mov eax, dword ptr [ebp - 0110h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8900_3:
lea ecx, [ebp - 0E4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f8900_4:
lea ecx, [ebp - 08Ch]
jmp near ptr CTask_86E778__destructor
_eh_unwind_5f8900_5:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f8900_6:
lea ecx, [ebp - 0CCh]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f8900_7:
mov eax, dword ptr [ebp - 0110h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8900_8:
lea ecx, [ebp - 0100h]
jmp near ptr CTaskComplexLeaveAnyCar__dtor
_eh_unwind_5f8900_9:
lea ecx, [ebp - 0D4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f8900_10:
lea ecx, [ebp - 0CCh]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f8900_11:
mov eax, dword ptr [ebp - 0110h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5f8900:
mov eax, offset _eh_funcinfo_5f8900
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
