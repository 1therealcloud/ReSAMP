.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ef160:byte
public _eh_unwind_5ef160_0
public _eh_unwind_5ef160_1
public _eh_unwind_5ef160_2
public _eh_unwind_5ef160_3
public _eh_handler_5ef160
.text segment byte public use32 'CODE'
_eh_unwind_5ef160_0:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5ef160_1:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5ef160_2:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5ef160_3:
mov eax, dword ptr [ebp - 028h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5ef160:
mov eax, offset _eh_funcinfo_5ef160
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
