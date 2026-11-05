.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern _ZN16CPedIntelligencedlEPv:near
extern _ZN17CAEPedAudioEntityD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN7CWeaponD2Ev:near
extern _ZN9CPhysicalD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_5e8030:byte
extern sub_4e34c0:near
extern sub_5de9e0:near
public _eh_unwind_5e8030_0
public _eh_unwind_5e8030_1
public _eh_unwind_5e8030_2
public _eh_unwind_5e8030_3
public _eh_unwind_5e8030_4
public _eh_unwind_5e8030_5
public _eh_unwind_5e8030_6
public _eh_unwind_5e8030_7
public _eh_unwind_5e8030_8
public _eh_handler_5e8030
.text segment byte public use32 'CODE'
_eh_unwind_5e8030_0:
mov ecx, dword ptr [ebp - 028h]
jmp near ptr _ZN9CPhysicalD2Ev
_eh_unwind_5e8030_1:
mov ecx, dword ptr [ebp - 028h]
add ecx, 0138h
jmp near ptr _ZN17CAEPedAudioEntityD2Ev
_eh_unwind_5e8030_2:
mov ecx, dword ptr [ebp - 028h]
add ecx, 0294h
jmp near ptr sub_4e34c0
_eh_unwind_5e8030_3:
mov ecx, dword ptr [ebp - 028h]
add ecx, 0394h
jmp near ptr sub_5de9e0
_eh_unwind_5e8030_4:
push offset _ZN7CWeaponD2Ev
push 0Dh
push 01Ch
mov eax, dword ptr [ebp - 028h]
add eax, 05A0h
push eax
call near ptr __vector_destructor
ret
_eh_unwind_5e8030_5:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN16CPedIntelligencedlEPv
pop ecx
ret
_eh_unwind_5e8030_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5e8030_7:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_5e8030_8:
lea ecx, [ebp - 024h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_handler_5e8030:
mov eax, offset _eh_funcinfo_5e8030
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end
