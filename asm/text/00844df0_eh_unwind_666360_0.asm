.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_666360:byte
public _eh_unwind_666360_0
public _eh_unwind_666360_5
public _eh_unwind_666360_4
public _eh_unwind_666360_6
public _eh_unwind_666360_3
public _eh_unwind_666360_1
public _eh_unwind_666360_2
public _eh_handler_666360
.text segment byte public use32 'CODE'
_eh_unwind_666360_0:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_666360_5:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_666360_4:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_666360_6:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_666360_3:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_666360_1:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_666360_2:
mov eax, dword ptr [ebp - 094h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_666360:
mov eax, offset _eh_funcinfo_666360
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
