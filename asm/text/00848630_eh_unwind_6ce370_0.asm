.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileD2Ev:near
extern _ZN13CRideAnimDataD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6ce370:byte
public _eh_unwind_6ce370_0
public _eh_unwind_6ce370_1
public _eh_handler_6ce370
.text segment byte public use32 'CODE'
_eh_unwind_6ce370_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN11CAutomobileD2Ev
_eh_unwind_6ce370_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 098Ch
jmp near ptr _ZN13CRideAnimDataD2Ev
_eh_handler_6ce370:
mov eax, offset _eh_funcinfo_6ce370
jmp near ptr ___CxxFrameHandler
.text ends
end
