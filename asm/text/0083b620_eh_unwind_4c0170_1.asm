.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CEventGotKnockedOverByCarD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4c0170:byte
public _eh_unwind_4c0170_1
public _eh_unwind_4c0170_3
public _eh_unwind_4c0170_4
public _eh_unwind_4c0170_2
public _eh_unwind_4c0170_5
public _eh_unwind_4c0170_6
public _eh_unwind_4c0170_0
public _eh_handler_4c0170
.text segment byte public use32 'CODE'
_eh_unwind_4c0170_1:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4c0170_3:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4c0170_4:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4c0170_2:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4c0170_5:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4c0170_6:
lea ecx, [ebp - 024h]
jmp near ptr _ZN25CEventGotKnockedOverByCarD2Ev
_eh_unwind_4c0170_0:
mov eax, dword ptr [ebp - 040h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_4c0170:
mov eax, offset _eh_funcinfo_4c0170
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
