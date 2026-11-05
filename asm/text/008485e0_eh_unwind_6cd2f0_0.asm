.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDanger__dtor:near
extern _ZN8CVehicledlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6cd2f0:byte
public _eh_unwind_6cd2f0_0
public _eh_unwind_6cd2f0_1
public _eh_unwind_6cd2f0_2
public _eh_unwind_6cd2f0_3
public _eh_handler_6cd2f0
.text segment byte public use32 'CODE'
_eh_unwind_6cd2f0_0:
mov eax, dword ptr [ebp - 068h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_unwind_6cd2f0_1:
lea ecx, [ebp - 028h]
jmp near ptr CEventDanger__dtor
_eh_unwind_6cd2f0_2:
lea ecx, [ebp - 028h]
jmp near ptr CEventDanger__dtor
_eh_unwind_6cd2f0_3:
mov eax, dword ptr [ebp - 068h]
push eax
call near ptr _ZN8CVehicledlEPv
pop ecx
ret
_eh_handler_6cd2f0:
mov eax, offset _eh_funcinfo_6cd2f0
jmp near ptr ___CxxFrameHandler
.text ends
end
