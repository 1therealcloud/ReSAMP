.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86F8B8__destructor:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_662a10:byte
public _eh_unwind_662a10_0
public _eh_unwind_662a10_1
public _eh_unwind_662a10_2
public _eh_unwind_662a10_3
public _eh_unwind_662a10_4
public _eh_handler_662a10
.text segment byte public use32 'CODE'
_eh_unwind_662a10_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662a10_1:
lea ecx, [ebp - 020h]
jmp near ptr _CEvent_86F8B8__destructor
_eh_unwind_662a10_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662a10_3:
mov eax, dword ptr [ebp - 03Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_662a10_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_662a10:
mov eax, offset _eh_funcinfo_662a10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh
.text ends
end
