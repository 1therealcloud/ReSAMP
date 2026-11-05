.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_594c10:byte
public _eh_unwind_594c10_0
public _eh_unwind_594c10_1
public _eh_handler_594c10
.text segment byte public use32 'CODE'
_eh_unwind_594c10_0:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_594c10_1:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_594c10:
mov eax, offset _eh_funcinfo_594c10
jmp near ptr ___CxxFrameHandler
.text ends
end
