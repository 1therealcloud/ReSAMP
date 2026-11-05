.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_643a60:byte
public _eh_unwind_643a60_0
public _eh_unwind_643a60_1
public _eh_handler_643a60
.text segment byte public use32 'CODE'
_eh_unwind_643a60_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_643a60_1:
lea ecx, [ebp - 020h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_handler_643a60:
mov eax, offset _eh_funcinfo_643a60
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
