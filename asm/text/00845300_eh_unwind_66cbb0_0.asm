.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _859DC4__destructor_0:near
extern _ZN12CTaskComplexD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66cbb0:byte
public _eh_unwind_66cbb0_0
public _eh_unwind_66cbb0_1
public _eh_handler_66cbb0
.text segment byte public use32 'CODE'
_eh_unwind_66cbb0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN12CTaskComplexD2Ev
_eh_unwind_66cbb0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 040h
jmp near ptr _859DC4__destructor_0
_eh_handler_66cbb0:
mov eax, offset _eh_funcinfo_66cbb0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
