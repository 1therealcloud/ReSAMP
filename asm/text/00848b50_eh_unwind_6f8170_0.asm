.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _859DC4__destructor_1:near
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6f8170:byte
public _eh_unwind_6f8170_0
public _eh_unwind_6f8170_1
public _eh_unwind_6f8170_2
public _eh_unwind_6f8170_3
public _eh_unwind_6f8170_4
public _eh_unwind_6f8170_5
public _eh_handler_6f8170
.text segment byte public use32 'CODE'
_eh_unwind_6f8170_0:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_6f8170_1:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6f8170_2:
lea ecx, [ebp - 07Ch]
jmp near ptr _859DC4__destructor_1
_eh_unwind_6f8170_3:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6f8170_4:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_6f8170_5:
mov eax, dword ptr [ebp - 0ACh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_6f8170:
mov eax, offset _eh_funcinfo_6f8170
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
