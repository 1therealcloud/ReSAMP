.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_41c070:byte
public _eh_unwind_41c070_0
public _eh_unwind_41c070_1
public _eh_unwind_41c070_2
public _eh_unwind_41c070_3
public _eh_handler_41c070
.text segment byte public use32 'CODE'
_eh_unwind_41c070_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_41c070_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_41c070_2:
lea ecx, [ebp - 024h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_41c070_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_41c070:
mov eax, offset _eh_funcinfo_41c070
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
