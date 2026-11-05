.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4a9470:byte
public _eh_unwind_4a9470_0
public _eh_unwind_4a9470_1
public _eh_unwind_4a9470_2
public _eh_handler_4a9470
.text segment byte public use32 'CODE'
_eh_unwind_4a9470_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN6List_cD2Ev
_eh_unwind_4a9470_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0Ch
jmp near ptr _ZN6List_cD2Ev
_eh_unwind_4a9470_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 01Ch
jmp near ptr _ZN6List_cD2Ev
_eh_handler_4a9470:
mov eax, offset _eh_funcinfo_4a9470
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
