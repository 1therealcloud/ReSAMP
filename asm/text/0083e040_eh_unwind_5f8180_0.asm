.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_5f8180:byte
public _eh_unwind_5f8180_0
public _eh_unwind_5f8180_1
public _eh_unwind_5f8180_2
public _eh_unwind_5f8180_3
public _eh_unwind_5f8180_4
public _eh_handler_5f8180
.text segment byte public use32 'CODE'
_eh_unwind_5f8180_0:
push offset _ZN20CTaskComplexSequenceD2Ev
push 8
push 040h
lea eax, [ebp - 020Ch]
push eax
call near ptr __vector_destructor
ret
_eh_unwind_5f8180_1:
mov eax, dword ptr [ebp - 0234h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8180_2:
mov eax, dword ptr [ebp - 0234h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8180_3:
mov eax, dword ptr [ebp - 023Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f8180_4:
mov eax, dword ptr [ebp - 023Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_5f8180:
mov eax, offset _eh_funcinfo_5f8180
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
