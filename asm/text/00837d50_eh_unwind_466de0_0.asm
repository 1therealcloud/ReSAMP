.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPeddlEPv:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_466de0:byte
public _eh_unwind_466de0_0
public _eh_unwind_466de0_2
public _eh_unwind_466de0_1
public _eh_unwind_466de0_3
public _eh_handler_466de0
.text segment byte public use32 'CODE'
_eh_unwind_466de0_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_466de0_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_466de0_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN4CPeddlEPv
pop ecx
ret
_eh_unwind_466de0_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_466de0:
mov eax, offset _eh_funcinfo_466de0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
