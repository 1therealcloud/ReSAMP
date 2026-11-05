.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicledlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_45ab10:byte
public _eh_unwind_45ab10_0
public _eh_unwind_45ab10_1
public _eh_unwind_45ab10_2
public _eh_handler_45ab10
.text segment byte public use32 'CODE'
_eh_unwind_45ab10_0:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_45ab10_1:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_45ab10_2:
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_handler_45ab10:
mov eax, offset _eh_funcinfo_45ab10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
