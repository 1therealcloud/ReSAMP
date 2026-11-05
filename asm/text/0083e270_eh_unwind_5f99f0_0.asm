.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEntitySeekPosCalculator@@QAE@XZ:near
extern ??1CTaskComplexMoveSeekEntity@@UAE@XZ:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN15CTaskSimpleNoneD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f99f0:byte
public _eh_unwind_5f99f0_0
public _eh_unwind_5f99f0_1
public _eh_unwind_5f99f0_2
public _eh_unwind_5f99f0_3
public _eh_handler_5f99f0
.text segment byte public use32 'CODE'
_eh_unwind_5f99f0_0:
lea ecx, [ebp - 058h]
jmp near ptr ??1CTaskComplexMoveSeekEntity@@UAE@XZ
_eh_unwind_5f99f0_1:
lea ecx, [ebp - 060h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_unwind_5f99f0_2:
lea ecx, [ebp - 058h]
jmp near ptr _ZN12CTaskComplexD2Ev
_eh_unwind_5f99f0_3:
lea ecx, [ebp - 018h]
jmp near ptr ??1CEntitySeekPosCalculator@@QAE@XZ
_eh_handler_5f99f0:
mov eax, offset _eh_funcinfo_5f99f0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
