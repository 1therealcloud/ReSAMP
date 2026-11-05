.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern _ZN4CPeddlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_47d210:byte
public _eh_unwind_47d210_0
public _eh_unwind_47d210_2
public _eh_unwind_47d210_1
public _eh_unwind_47d210_3
public _eh_handler_47d210
.text segment byte public use32 'CODE'
_eh_unwind_47d210_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_47d210_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_47d210_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_47d210_3:
lea ecx, [ebp - 02Ch]
jmp near ptr CTaskSimpleCarSetPedInVehicle__dtor
_eh_handler_47d210:
mov eax, offset _eh_funcinfo_47d210
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
