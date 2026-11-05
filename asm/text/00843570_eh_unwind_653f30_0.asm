.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_653f30:byte
public _eh_unwind_653f30_0
public _eh_handler_653f30
.text segment byte public use32 'CODE'
_eh_unwind_653f30_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN11CTaskSimpleD2Ev
_eh_handler_653f30:
mov eax, offset _eh_funcinfo_653f30
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
