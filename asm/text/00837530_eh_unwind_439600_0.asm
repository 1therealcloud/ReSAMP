.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_439600:byte
public _eh_unwind_439600_0
public _eh_unwind_439600_1
public _eh_handler_439600
.text segment byte public use32 'CODE'
_eh_unwind_439600_0:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_439600_1:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_439600:
mov eax, offset _eh_funcinfo_439600
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
