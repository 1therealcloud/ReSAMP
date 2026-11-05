.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEntitySeekPosCalculator@@QAE@XZ:near
extern _ZN12CTaskComplexD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_46ac10:byte
public _eh_unwind_46ac10_0
public _eh_unwind_46ac10_1
public _eh_handler_46ac10
.text segment byte public use32 'CODE'
_eh_unwind_46ac10_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN12CTaskComplexD2Ev
_eh_unwind_46ac10_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 040h
jmp near ptr ??1CEntitySeekPosCalculator@@QAE@XZ
_eh_handler_46ac10:
mov eax, offset _eh_funcinfo_46ac10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
