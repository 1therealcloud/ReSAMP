.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _VehicleStructPool__release:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4c95c0:byte
public _eh_unwind_4c95c0_0
public _eh_handler_4c95c0
.text segment byte public use32 'CODE'
_eh_unwind_4c95c0_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _VehicleStructPool__release
pop ecx
ret
_eh_handler_4c95c0:
mov eax, offset _eh_funcinfo_4c95c0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
