.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DAC4__destructor:near
extern _CTask_86DA48__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69d460:byte
public _eh_unwind_69d460_0
public _eh_unwind_69d460_1
public _eh_unwind_69d460_2
public _eh_unwind_69d460_3
public _eh_unwind_69d460_4
public _eh_unwind_69d460_5
public _eh_unwind_69d460_6
public _eh_unwind_69d460_7
public _eh_unwind_69d460_8
public _eh_unwind_69d460_9
public _eh_handler_69d460
.text segment byte public use32 'CODE'
_eh_unwind_69d460_0:
lea ecx, [ebp - 09Ch]
jmp near ptr CTask_86DAC4__destructor
_eh_unwind_69d460_1:
lea ecx, [ebp - 0B0h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69d460_2:
lea ecx, [ebp - 084h]
jmp near ptr _CTask_86DA48__destructor
_eh_unwind_69d460_3:
lea ecx, [ebp - 0BCh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69d460_4:
lea ecx, [ebp - 09Ch]
jmp near ptr CTask_86DAC4__destructor
_eh_unwind_69d460_5:
lea ecx, [ebp - 0BCh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69d460_6:
lea ecx, [ebp - 070h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_69d460_7:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69d460_8:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69d460_9:
lea ecx, [ebp - 0A4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_69d460:
mov eax, offset _eh_funcinfo_69d460
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
