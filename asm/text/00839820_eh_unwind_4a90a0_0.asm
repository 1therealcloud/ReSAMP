.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4a90a0:byte
public _eh_unwind_4a90a0_0
public _eh_unwind_4a90a0_1
public _eh_unwind_4a90a0_2
public _eh_handler_4a90a0
.text segment byte public use32 'CODE'
_eh_unwind_4a90a0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN6List_cD2Ev
_eh_unwind_4a90a0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0Ch
jmp near ptr _ZN6List_cD2Ev
_eh_unwind_4a90a0_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 01Ch
jmp near ptr _ZN6List_cD2Ev
_eh_handler_4a90a0:
mov eax, offset _eh_funcinfo_4a90a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
