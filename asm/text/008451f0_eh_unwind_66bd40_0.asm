.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventAreaCodesD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_66bd40:byte
public _eh_unwind_66bd40_0
public _eh_unwind_66bd40_1
public _eh_unwind_66bd40_2
public _eh_handler_66bd40
.text segment byte public use32 'CODE'
_eh_unwind_66bd40_0:
lea ecx, [ebp - 01Ch]
jmp near ptr _ZN15CEventAreaCodesD2Ev
_eh_unwind_66bd40_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_66bd40_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_66bd40:
mov eax, offset _eh_funcinfo_66bd40
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
