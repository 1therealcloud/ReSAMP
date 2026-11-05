.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommandToGroup__dtor:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_60a1d0:byte
public _eh_unwind_60a1d0_0
public _eh_unwind_60a1d0_1
public _eh_unwind_60a1d0_2
public _eh_handler_60a1d0
.text segment byte public use32 'CODE'
_eh_unwind_60a1d0_0:
lea ecx, [ebp - 028h]
jmp near ptr CEventPlayerCommandToGroup__dtor
_eh_unwind_60a1d0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_60a1d0_2:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_handler_60a1d0:
mov eax, offset _eh_funcinfo_60a1d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
