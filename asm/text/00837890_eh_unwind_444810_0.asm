.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN4CPeddlEPv:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_444810:byte
public _eh_unwind_444810_0
public _eh_unwind_444810_1
public _eh_unwind_444810_2
public _eh_unwind_444810_3
public _eh_unwind_444810_4
public _eh_handler_444810
.text segment byte public use32 'CODE'
_eh_unwind_444810_0:
mov eax, dword ptr [ebp - 0C0h]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_444810_1:
mov eax, dword ptr [ebp - 0C0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444810_2:
lea ecx, [ebp - 024h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_unwind_444810_3:
mov eax, dword ptr [ebp - 034h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_444810_4:
lea ecx, [ebp - 074h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_444810:
mov eax, offset _eh_funcinfo_444810
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
