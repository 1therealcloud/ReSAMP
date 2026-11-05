.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev:near
extern _ZN4CPeddlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_469390:byte
public _eh_unwind_469390_0
public _eh_unwind_469390_2
public _eh_unwind_469390_1
public _eh_unwind_469390_3
public _eh_handler_469390
.text segment byte public use32 'CODE'
_eh_unwind_469390_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_469390_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_469390_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_469390_3:
lea ecx, [ebp - 028h]
jmp near ptr _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev
_eh_handler_469390:
mov eax, offset _eh_funcinfo_469390
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
