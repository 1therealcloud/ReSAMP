.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN16CEventGunAimedAtD2Ev:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_60b650:byte
public _eh_unwind_60b650_0
public _eh_unwind_60b650_1
public _eh_unwind_60b650_2
public _eh_handler_60b650
.text segment byte public use32 'CODE'
_eh_unwind_60b650_0:
mov eax, dword ptr [ebp - 080h]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_60b650_1:
lea ecx, [ebp - 064h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_60b650_2:
lea ecx, [ebp - 050h]
jmp near ptr _ZN16CEventGunAimedAtD2Ev
_eh_handler_60b650:
mov eax, offset _eh_funcinfo_60b650
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
