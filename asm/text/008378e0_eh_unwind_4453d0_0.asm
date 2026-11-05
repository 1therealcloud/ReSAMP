.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN4CPeddlEPv:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4453d0:byte
public _eh_unwind_4453d0_0
public _eh_unwind_4453d0_1
public _eh_unwind_4453d0_2
public _eh_handler_4453d0
.text segment byte public use32 'CODE'
_eh_unwind_4453d0_0:
mov eax, dword ptr [ebp - 05Ch]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_4453d0_1:
mov eax, dword ptr [ebp - 05Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_4453d0_2:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_4453d0:
mov eax, offset _eh_funcinfo_4453d0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
