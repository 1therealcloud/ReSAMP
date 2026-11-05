.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_655570:byte
public _eh_unwind_655570_0
public _eh_unwind_655570_1
public _eh_handler_655570
.text segment byte public use32 'CODE'
_eh_unwind_655570_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_655570_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_655570:
mov eax, offset _eh_funcinfo_655570
jmp near ptr ___CxxFrameHandler
.text ends
end
