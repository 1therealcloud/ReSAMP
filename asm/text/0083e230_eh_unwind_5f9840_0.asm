.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleNoneD2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5f9840:byte
public _eh_unwind_5f9840_0
public _eh_unwind_5f9840_1
public _eh_unwind_5f9840_2
public _eh_unwind_5f9840_3
public _eh_unwind_5f9840_4
public _eh_handler_5f9840
.text segment byte public use32 'CODE'
_eh_unwind_5f9840_0:
lea ecx, [ebp - 04Ch]
jmp near ptr _ZN20CTaskComplexSequenceD2Ev
_eh_unwind_5f9840_1:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f9840_2:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f9840_3:
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5f9840_4:
lea ecx, [ebp - 054h]
jmp near ptr _ZN15CTaskSimpleNoneD2Ev
_eh_handler_5f9840:
mov eax, offset _eh_funcinfo_5f9840
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
