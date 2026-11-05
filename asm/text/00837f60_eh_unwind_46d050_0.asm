.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_46d050:byte
public _eh_unwind_46d050_0
public _eh_unwind_46d050_1
public _eh_unwind_46d050_2
public _eh_unwind_46d050_3
public _eh_unwind_46d050_4
public _eh_unwind_46d050_5
public _eh_unwind_46d050_6
public _eh_unwind_46d050_7
public _eh_handler_46d050
.text segment byte public use32 'CODE'
_eh_unwind_46d050_0:
mov eax, dword ptr [ebp - 0BCh]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_1:
mov eax, dword ptr [ebp - 0B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_2:
mov eax, dword ptr [ebp - 0B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_3:
mov eax, dword ptr [ebp - 0B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_4:
mov eax, dword ptr [ebp - 0B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_5:
mov eax, dword ptr [ebp - 0B8h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_6:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_46d050_7:
mov eax, dword ptr [ebp - 0B0h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_46d050:
mov eax, offset _eh_funcinfo_46d050
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
