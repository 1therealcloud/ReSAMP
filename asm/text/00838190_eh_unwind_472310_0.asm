.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_472310:byte
public _eh_unwind_472310_0
public _eh_unwind_472310_1
public _eh_unwind_472310_2
public _eh_unwind_472310_3
public _eh_unwind_472310_4
public _eh_unwind_472310_5
public _eh_unwind_472310_6
public _eh_unwind_472310_7
public _eh_unwind_472310_8
public _eh_unwind_472310_9
public _eh_handler_472310
.text segment byte public use32 'CODE'
_eh_unwind_472310_0:
mov eax, dword ptr [ebp - 0168h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_1:
mov eax, dword ptr [ebp - 0168h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_2:
mov eax, dword ptr [ebp - 0158h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_3:
mov eax, dword ptr [ebp - 0158h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_4:
mov eax, dword ptr [ebp - 0158h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_5:
mov eax, dword ptr [ebp - 0158h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_6:
mov eax, dword ptr [ebp - 0168h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_7:
mov eax, dword ptr [ebp - 0168h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_8:
mov eax, dword ptr [ebp - 0168h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_472310_9:
mov eax, dword ptr [ebp - 0158h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_472310:
mov eax, offset _eh_funcinfo_472310
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
