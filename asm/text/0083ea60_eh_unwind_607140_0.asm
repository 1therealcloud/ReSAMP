.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManagerD2Ev:near
extern _ZN13CEventHandlerD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_607140:byte
public _eh_unwind_607140_0
public _eh_unwind_607140_1
public _eh_handler_607140
.text segment byte public use32 'CODE'
_eh_unwind_607140_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 4
jmp near ptr _ZN12CTaskManagerD2Ev
_eh_unwind_607140_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 034h
jmp near ptr _ZN13CEventHandlerD2Ev
_eh_handler_607140:
mov eax, offset _eh_funcinfo_607140
jmp near ptr ___CxxFrameHandler
.text ends
end
