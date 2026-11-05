.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_674930:byte
public _eh_unwind_674930_0
public _eh_unwind_674930_1
public _eh_handler_674930
.text segment byte public use32 'CODE'
_eh_unwind_674930_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN12CTaskComplexD2Ev
_eh_unwind_674930_1:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN12CPatrolRoutedlEPv
pop ecx
ret
_eh_handler_674930:
mov eax, offset _eh_funcinfo_674930
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
