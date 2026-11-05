.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_486300:byte
public _eh_unwind_486300_0
public _eh_unwind_486300_1
public _eh_unwind_486300_2
public _eh_unwind_486300_3
public _eh_handler_486300
.text segment byte public use32 'CODE'
_eh_unwind_486300_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_486300_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_486300_2:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_486300_3:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_486300:
mov eax, offset _eh_funcinfo_486300
jmp near ptr ___CxxFrameHandler
.text ends
end
