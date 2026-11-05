.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CObjectdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_614720:byte
public _eh_unwind_614720_0
public _eh_unwind_614720_1
public _eh_unwind_614720_2
public _eh_unwind_614720_3
public _eh_unwind_614720_4
public _eh_unwind_614720_5
public _eh_unwind_614720_6
public _eh_unwind_614720_7
public _eh_unwind_614720_8
public _eh_handler_614720
.text segment byte public use32 'CODE'
_eh_unwind_614720_0:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_1:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_2:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_3:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_4:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_5:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_6:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_614720_7:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN7CObjectdlEPv
pop ecx
ret
_eh_unwind_614720_8:
mov eax, dword ptr [ebp - 0128h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_614720:
mov eax, offset _eh_funcinfo_614720
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
