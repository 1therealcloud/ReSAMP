.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86DA48__destructor:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN22CTaskSimpleGangDriveByD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_69cc30:byte
public _eh_unwind_69cc30_0
public _eh_unwind_69cc30_1
public _eh_unwind_69cc30_2
public _eh_unwind_69cc30_3
public _eh_unwind_69cc30_4
public _eh_unwind_69cc30_5
public _eh_unwind_69cc30_6
public _eh_unwind_69cc30_7
public _eh_unwind_69cc30_8
public _eh_unwind_69cc30_9
public _eh_handler_69cc30
.text segment byte public use32 'CODE'
_eh_unwind_69cc30_0:
lea ecx, [ebp - 098h]
jmp near ptr _ZN22CTaskSimpleGangDriveByD2Ev
_eh_unwind_69cc30_1:
lea ecx, [ebp - 0E4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69cc30_2:
lea ecx, [ebp - 0CCh]
jmp near ptr _CTask_86DA48__destructor
_eh_unwind_69cc30_3:
lea ecx, [ebp - 0ECh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69cc30_4:
lea ecx, [ebp - 098h]
jmp near ptr _ZN22CTaskSimpleGangDriveByD2Ev
_eh_unwind_69cc30_5:
lea ecx, [ebp - 0DCh]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_69cc30_6:
lea ecx, [ebp - 050h]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_69cc30_7:
mov eax, dword ptr [ebp - 0E4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69cc30_8:
mov eax, dword ptr [ebp - 0E4h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_69cc30_9:
lea ecx, [ebp - 0D4h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_69cc30:
mov eax, offset _eh_funcinfo_69cc30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
