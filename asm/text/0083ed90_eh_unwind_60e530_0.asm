.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN16CEventGunAimedAtD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_60e530:byte
public _eh_unwind_60e530_0
public _eh_unwind_60e530_1
public _eh_unwind_60e530_2
public _eh_handler_60e530
.text segment byte public use32 'CODE'
_eh_unwind_60e530_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_60e530_1:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_60e530_2:
lea ecx, [ebp - 024h]
jmp near ptr _ZN16CEventGunAimedAtD2Ev
_eh_handler_60e530:
mov eax, offset _eh_funcinfo_60e530
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
