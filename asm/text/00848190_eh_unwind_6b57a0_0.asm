.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CRideAnimDataD2Ev:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicleD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6b57a0:byte
public _eh_unwind_6b57a0_0
public _eh_unwind_6b57a0_1
public _eh_unwind_6b57a0_2
public _eh_handler_6b57a0
.text segment byte public use32 'CODE'
_eh_unwind_6b57a0_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN8CVehicleD2Ev
_eh_unwind_6b57a0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 05CCh
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6b57a0_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0640h
jmp near ptr _ZN13CRideAnimDataD2Ev
_eh_handler_6b57a0:
mov eax, offset _eh_funcinfo_6b57a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
