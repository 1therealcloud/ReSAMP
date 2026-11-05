.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern CEventBuildingCollision__dtor:near
extern CEventPedCollisionWithPed__dtor:near
extern CEventPedCollisionWithPlayer__dtor:near
extern CEventPlayerCollisionWithPed__dtor:near
extern CEventVehicleCollision__dtor:near
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85ACA8__destructor:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN16CEventSoundQuietD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_604500:byte
public _eh_unwind_604500_0
public _eh_unwind_604500_1
public _eh_unwind_604500_3
public _eh_unwind_604500_4
public _eh_unwind_604500_2
public _eh_unwind_604500_5
public _eh_unwind_604500_6
public _eh_unwind_604500_7
public _eh_unwind_604500_8
public _eh_unwind_604500_9
public _eh_unwind_604500_10
public _eh_unwind_604500_11
public _eh_unwind_604500_12
public _eh_unwind_604500_13
public _eh_unwind_604500_14
public _eh_unwind_604500_15
public _eh_handler_604500
.text segment byte public use32 'CODE'
_eh_unwind_604500_0:
lea ecx, [ebp - 0E0h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_604500_1:
lea ecx, [ebp - 0ACh]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_604500_3:
lea ecx, [ebp - 0E0h]
jmp near ptr CPedDamageResponseCalculator__dtor
_eh_unwind_604500_4:
lea ecx, [ebp - 0ACh]
jmp near ptr _ZN12CEventDamageD2Ev
_eh_unwind_604500_2:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventVehicleCollision__dtor
_eh_unwind_604500_5:
lea ecx, [ebp - 0E0h]
jmp near ptr CEventPlayerCollisionWithPed__dtor
_eh_unwind_604500_6:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventPedCollisionWithPlayer__dtor
_eh_unwind_604500_7:
lea ecx, [ebp - 0E0h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_604500_8:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventPedCollisionWithPed__dtor
_eh_unwind_604500_9:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventPlayerCollisionWithPed__dtor
_eh_unwind_604500_10:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventPedCollisionWithPlayer__dtor
_eh_unwind_604500_11:
lea ecx, [ebp - 0E0h]
jmp near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
_eh_unwind_604500_12:
lea ecx, [ebp - 0ACh]
jmp near ptr CEventPedCollisionWithPed__dtor
_eh_unwind_604500_13:
lea ecx, [ebp - 0E0h]
jmp near ptr _CEvent_85ACA8__destructor
_eh_unwind_604500_14:
lea ecx, [ebp - 0E0h]
jmp near ptr CEventBuildingCollision__dtor
_eh_unwind_604500_15:
lea ecx, [ebp - 038h]
jmp near ptr _ZN16CEventSoundQuietD2Ev
_eh_handler_604500:
mov eax, offset _eh_funcinfo_604500
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
