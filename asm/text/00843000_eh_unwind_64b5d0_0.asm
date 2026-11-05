.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_64b5d0:byte
public _eh_unwind_64b5d0_0
public _eh_unwind_64b5d0_1
public _eh_handler_64b5d0
.text segment byte public use32 'CODE'
_eh_unwind_64b5d0_0:
lea ecx, [ebp - 024h]
jmp near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
_eh_unwind_64b5d0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_64b5d0:
mov eax, offset _eh_funcinfo_64b5d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
