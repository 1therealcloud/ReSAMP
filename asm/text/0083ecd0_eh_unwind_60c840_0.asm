.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86D0E0__destructor:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_60c840:byte
public _eh_unwind_60c840_0
public _eh_unwind_60c840_1
public _eh_unwind_60c840_2
public _eh_unwind_60c840_3
public _eh_unwind_60c840_4
public _eh_handler_60c840
.text segment byte public use32 'CODE'
_eh_unwind_60c840_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_60c840_1:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_60c840_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_60c840_3:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_60c840_4:
lea ecx, [ebp - 048h]
jmp near ptr _CEvent_86D0E0__destructor
_eh_handler_60c840:
mov eax, offset _eh_funcinfo_60c840
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
