.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_665e00:byte
public _eh_unwind_665e00_0
public _eh_unwind_665e00_5
public _eh_unwind_665e00_6
public _eh_unwind_665e00_2
public _eh_unwind_665e00_3
public _eh_unwind_665e00_4
public _eh_unwind_665e00_1
public _eh_handler_665e00
.text segment byte public use32 'CODE'
_eh_unwind_665e00_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_5:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_665e00_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_665e00:
mov eax, offset _eh_funcinfo_665e00
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
