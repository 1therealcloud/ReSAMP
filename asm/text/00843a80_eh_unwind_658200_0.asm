.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_658200:byte
public _eh_unwind_658200_0
public _eh_unwind_658200_1
public _eh_handler_658200
.text segment byte public use32 'CODE'
_eh_unwind_658200_0:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_unwind_658200_1:
mov eax, dword ptr [ebp - 048h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_658200:
mov eax, offset _eh_funcinfo_658200
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
