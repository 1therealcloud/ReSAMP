.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_640be0:byte
public _eh_unwind_640be0_1
public _eh_unwind_640be0_0
public _eh_unwind_640be0_2
public _eh_handler_640be0
.text segment byte public use32 'CODE'
_eh_unwind_640be0_1:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_640be0_0:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_640be0_2:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_640be0:
mov eax, offset _eh_funcinfo_640be0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
