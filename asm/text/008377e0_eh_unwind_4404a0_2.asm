.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4404a0:byte
public _eh_unwind_4404a0_2
public _eh_unwind_4404a0_3
public _eh_unwind_4404a0_0
public _eh_unwind_4404a0_1
public _eh_handler_4404a0
.text segment byte public use32 'CODE'
_eh_unwind_4404a0_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_4404a0_3:
lea ecx, [ebp - 020h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_4404a0_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_4404a0_1:
lea ecx, [ebp - 034h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_handler_4404a0:
mov eax, offset _eh_funcinfo_4404a0
jmp near ptr ___CxxFrameHandler
.text ends
end
