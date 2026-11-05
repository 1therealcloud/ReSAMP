.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_682e20:byte
public _eh_unwind_682e20_3
public _eh_unwind_682e20_0
public _eh_unwind_682e20_1
public _eh_unwind_682e20_2
public _eh_unwind_682e20_5
public _eh_unwind_682e20_4
public _eh_handler_682e20
.text segment byte public use32 'CODE'
_eh_unwind_682e20_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_682e20_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_682e20_1:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_682e20_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_682e20_5:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_682e20_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_682e20:
mov eax, offset _eh_funcinfo_682e20
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh
.text ends
end
