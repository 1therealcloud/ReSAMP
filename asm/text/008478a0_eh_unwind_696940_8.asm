.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_696940:byte
public _eh_unwind_696940_8
public _eh_unwind_696940_15
public _eh_unwind_696940_19
public _eh_handler_696940
.text segment byte public use32 'CODE'
_eh_unwind_696940_8:
lea ecx, [ebp - 02Ch]
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
_eh_unwind_696940_15:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_696940_19:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_696940:
mov eax, offset _eh_funcinfo_696940
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
