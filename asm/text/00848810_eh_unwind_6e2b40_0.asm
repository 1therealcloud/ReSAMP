.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntityD2Ev:near
extern _ZN9CPhysicalD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6e2b40:byte
public _eh_unwind_6e2b40_0
public _eh_unwind_6e2b40_1
public _eh_handler_6e2b40
.text segment byte public use32 'CODE'
_eh_unwind_6e2b40_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN9CPhysicalD2Ev
_eh_unwind_6e2b40_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0138h
jmp near ptr _ZN21CAEVehicleAudioEntityD2Ev
_eh_handler_6e2b40:
mov eax, offset _eh_funcinfo_6e2b40
jmp near ptr ___CxxFrameHandler
.text ends
end
