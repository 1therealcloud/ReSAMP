.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86DA48__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69d170:byte
public _eh_unwind_69d170_0
public _eh_unwind_69d170_1
public _eh_unwind_69d170_2
public _eh_unwind_69d170_3
public _eh_unwind_69d170_4
public _eh_unwind_69d170_5
public _eh_handler_69d170
.text segment byte public use32 'CODE'
_eh_unwind_69d170_0:
lea ecx, [ebp - 084h]
jmp near ptr _CTask_86DA48__destructor
_eh_unwind_69d170_1:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69d170_2:
lea ecx, [ebp - 070h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_69d170_3:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69d170_4:
mov eax, dword ptr [ebp - 09Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69d170_5:
lea ecx, [ebp - 090h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_69d170:
mov eax, offset _eh_funcinfo_69d170
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end
