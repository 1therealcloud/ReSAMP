.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev:near
extern _ZN5CTaskdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_650280:byte
public _eh_unwind_650280_0
public _eh_unwind_650280_1
public _eh_unwind_650280_2
public _eh_unwind_650280_3
public _eh_handler_650280
.text segment byte public use32 'CODE'
_eh_unwind_650280_0:
lea ecx, [ebp - 048h]
jmp near ptr _ZN30CTaskSimpleCarSetPedInAsDriverD2Ev
_eh_unwind_650280_1:
mov eax, dword ptr [ebp - 04Ch]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_650280_2:
lea ecx, [ebp - 02Ch]
jmp near ptr CTaskSimpleCarSetPedInVehicle__dtor
_eh_unwind_650280_3:
mov eax, dword ptr [ebp + 010h]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_650280:
mov eax, offset _eh_funcinfo_650280
jmp near ptr ___CxxFrameHandler
.text ends
end
