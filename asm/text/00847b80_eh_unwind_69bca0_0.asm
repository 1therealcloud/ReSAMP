.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69bca0:byte
public _eh_unwind_69bca0_0
public _eh_unwind_69bca0_1
public _eh_unwind_69bca0_2
public _eh_unwind_69bca0_3
public _eh_unwind_69bca0_4
public _eh_unwind_69bca0_5
public _eh_unwind_69bca0_6
public _eh_unwind_69bca0_7
public _eh_unwind_69bca0_8
public _eh_unwind_69bca0_9
public _eh_handler_69bca0
.text segment byte public use32 'CODE'
_eh_unwind_69bca0_0:
lea ecx, [ebp - 02C0h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_69bca0_1:
mov eax, dword ptr [ebp - 02D8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_2:
mov eax, dword ptr [ebp - 02D8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_3:
mov eax, dword ptr [ebp - 02D8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_4:
mov eax, dword ptr [ebp - 02D4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_5:
lea ecx, [ebp - 02CCh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69bca0_6:
lea ecx, [ebp - 0280h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_69bca0_7:
mov eax, dword ptr [ebp - 02D4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_8:
mov eax, dword ptr [ebp - 02D4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69bca0_9:
mov eax, dword ptr [ebp - 02D4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_69bca0:
mov eax, offset _eh_funcinfo_69bca0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
