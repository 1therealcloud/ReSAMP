.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroupD2Ev:near
extern _ZN12CTaskManagerD2Ev:near
extern _ZN13CEventHandlerD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_607300:byte
extern sub_605fb0:near
extern sub_606000:near
public _eh_unwind_607300_0
public _eh_unwind_607300_1
public _eh_unwind_607300_2
public _eh_unwind_607300_3
public _eh_unwind_607300_4
public _eh_handler_607300
.text segment byte public use32 'CODE'
_eh_unwind_607300_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 4
jmp near ptr _ZN12CTaskManagerD2Ev
_eh_unwind_607300_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 034h
jmp near ptr _ZN13CEventHandlerD2Ev
_eh_unwind_607300_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 068h
jmp near ptr _ZN11CEventGroupD2Ev
_eh_unwind_607300_3:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0D4h
jmp near ptr sub_605fb0
_eh_unwind_607300_4:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0124h
jmp near ptr sub_606000
_eh_handler_607300:
mov eax, offset _eh_funcinfo_607300
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
