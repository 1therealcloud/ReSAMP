.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f7cc0:byte
public _eh_unwind_5f7cc0_0
public _eh_unwind_5f7cc0_1
public _eh_handler_5f7cc0
.text segment byte public use32 'CODE'
_eh_unwind_5f7cc0_0:
mov eax, dword ptr [ebp - 024h]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_5f7cc0_1:
lea ecx, [ebp - 020h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_handler_5f7cc0:
mov eax, offset _eh_funcinfo_5f7cc0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
