.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_63cc30:byte
public _eh_unwind_63cc30_0
public _eh_handler_63cc30
.text segment byte public use32 'CODE'
_eh_unwind_63cc30_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN20CTaskComplexCarDriveD2Ev
_eh_handler_63cc30:
mov eax, offset _eh_funcinfo_63cc30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
