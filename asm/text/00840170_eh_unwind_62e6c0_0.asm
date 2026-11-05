.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _859DC4__destructor_2:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_62e6c0:byte
public _eh_unwind_62e6c0_0
public _eh_unwind_62e6c0_1
public _eh_unwind_62e6c0_2
public _eh_unwind_62e6c0_3
public _eh_unwind_62e6c0_4
public _eh_handler_62e6c0
.text segment byte public use32 'CODE'
_eh_unwind_62e6c0_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_62e6c0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_62e6c0_2:
lea ecx, [ebp - 018h]
jmp near ptr _859DC4__destructor_2
_eh_unwind_62e6c0_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_62e6c0_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_62e6c0:
mov eax, offset _eh_funcinfo_62e6c0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
