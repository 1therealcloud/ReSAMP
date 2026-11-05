.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_41da30:byte
public _eh_unwind_41da30_0
public _eh_unwind_41da30_1
public _eh_unwind_41da30_2
public _eh_unwind_41da30_3
public _eh_handler_41da30
.text segment byte public use32 'CODE'
_eh_unwind_41da30_0:
mov eax, dword ptr [ebp - 027Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_41da30_1:
mov eax, dword ptr [ebp - 027Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_41da30_2:
mov eax, dword ptr [ebp - 027Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_41da30_3:
lea ecx, [ebp - 01B0h]
jmp near ptr _ZN19CEventScriptCommandD2Ev
_eh_handler_41da30:
mov eax, offset _eh_funcinfo_41da30
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end
