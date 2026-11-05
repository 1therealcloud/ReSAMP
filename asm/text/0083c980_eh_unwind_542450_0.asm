.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntityD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_542450:byte
extern dummy_542080:near
public _eh_unwind_542450_0
public _eh_unwind_542450_1
public _eh_handler_542450
.text segment byte public use32 'CODE'
_eh_unwind_542450_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN7CEntityD2Ev
_eh_unwind_542450_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0B0h
jmp near ptr dummy_542080
_eh_handler_542450:
mov eax, offset _eh_funcinfo_542450
jmp near ptr ___CxxFrameHandler
.text ends
end
