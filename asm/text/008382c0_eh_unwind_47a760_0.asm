.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_47a760:byte
public _eh_unwind_47a760_0
public _eh_unwind_47a760_1
public _eh_unwind_47a760_2
public _eh_handler_47a760
.text segment byte public use32 'CODE'
_eh_unwind_47a760_0:
lea ecx, [ebp - 013Ch]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_47a760_1:
mov eax, dword ptr [ebp - 0154h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_47a760_2:
mov eax, dword ptr [ebp - 0154h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_47a760:
mov eax, offset _eh_funcinfo_47a760
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
