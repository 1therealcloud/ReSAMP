.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_46b460:byte
public _eh_unwind_46b460_0
public _eh_unwind_46b460_1
public _eh_unwind_46b460_2
public _eh_unwind_46b460_3
public _eh_unwind_46b460_4
public _eh_unwind_46b460_5
public _eh_unwind_46b460_6
public _eh_unwind_46b460_7
public _eh_unwind_46b460_8
public _eh_unwind_46b460_9
public _eh_unwind_46b460_10
public _eh_unwind_46b460_11
public _eh_unwind_46b460_12
public _eh_handler_46b460
.text segment byte public use32 'CODE'
_eh_unwind_46b460_0:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_1:
mov eax, dword ptr [ebp - 0140h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_2:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_3:
mov eax, dword ptr [ebp - 0134h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_4:
mov eax, dword ptr [ebp - 0140h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_5:
mov eax, dword ptr [ebp - 0140h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_6:
mov eax, dword ptr [ebp - 0140h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_7:
lea ecx, [ebp - 09Ch]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_46b460_8:
lea ecx, [ebp - 054h]
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_46b460_9:
mov eax, dword ptr [ebp - 0140h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_10:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_11:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46b460_12:
mov eax, dword ptr [ebp - 0144h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_46b460:
mov eax, offset _eh_funcinfo_46b460
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
