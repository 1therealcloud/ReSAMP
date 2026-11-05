.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _CSurfaceData__getRoughness:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CPlayerPed17ResetPlayerBreathEv:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CAutomobile11TankControlEv:near
extern _ZN11CAutomobile14NitrousControlEa:near
extern _ZN11CAutomobile15ProcessBuoyancyEv:near
extern _ZN11CAutomobile15TowTruckControlEv:near
extern _ZN11CAutomobile16BoostJumpControlEv:near
extern _ZN11CAutomobile16FireTruckControlEP5CFire:near
extern _ZN11CAutomobile16HydraulicControlEv:near
extern _ZN11CAutomobile16ProcessHarvesterEv:near
extern _ZN11CAutomobile19ProcessAutoBusDoorsEv:near
extern _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb:near
extern _ZN11CAutomobile21UpdateMovingCollisionEf:near
extern _ZN11CAutomobile26ProcessCarOnFireAndExplodeEh:near
extern _ZN11CAutomobile7IsInAirEv:near
extern _ZN13cTransmission26CalculateDriveAccelerationERKfRhRfS1_PfS4_hh:near
extern _ZN14SurfaceInfos_c15GetSkidmarkTypeEj:near
extern _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint:near
extern _ZN16cHandlingDataMgr14GetBoatPointerEh:near
extern _ZN21CAEVehicleAudioEntity7ServiceEv:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN4CPad18GetCarGunLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CCarAI22MakeWayForCarWithSirenEP8CVehicle:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld20bForceProcessControlE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CGarages14TriggerMessageEPcsts:near
extern _ZN8CVehicle15ProcessCarAlarmEv:near
extern _ZN8CVehicle16UpdateClumpAlphaEv:near
extern _ZN8CVehicle18ProcessBoatControlEP17tBoatHandlingDataRfbb:near
extern _ZN8CVehicle19ProcessSirenAndHornEb:near
extern _ZN8CVehicle19UpdatePassengerListEv:near
extern _ZN9CPhysical11SkipPhysicsEv:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern _ZNK8CVehicle14CanPedEnterCarEv:near
extern _ZNK8CVehicle9UsesSirenEv:near
extern __CIasin:near
extern __CIpow:near
extern __ftol2:near
extern _rand:near
extern aGa_12:byte
extern dummy_424100:near
extern fMinusOne:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_surfaceInfos:byte
extern mod_HandlingManager:byte
extern sub_42ce40:near
extern sub_6dfc50:near
extern sub_6e0050:near
extern unk_858628:byte
extern unk_858a10:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_858f08:byte
extern unk_858f40:byte
extern unk_858fcc:byte
extern unk_85901c:byte
extern unk_859048:byte
extern unk_8595ec:byte
extern unk_8598b0:byte
extern unk_859918:byte
extern unk_859994:byte
extern unk_859cd8:byte
extern unk_859cdc:byte
extern unk_859ef8:byte
extern unk_859f80:byte
extern unk_863244:byte
extern unk_86cd78:byte
extern unk_86cd7c:byte
extern unk_870fd0:byte
extern unk_871028:byte
extern unk_871260:byte
extern unk_871264:byte
extern unk_871268:byte
extern unk_8d320c:byte
extern unk_8d3210:byte
extern unk_8d3214:byte
extern unk_8d3498:byte
extern unk_8d349c:byte
extern unk_8d34a0:byte
extern unk_8d34a4:byte
extern unk_96914c:byte
extern unk_969152:byte
extern unk_969165:byte
extern unk_96918b:byte
extern unk_a9b7f8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_c1bfec:byte
extern unk_c1cb78:byte
extern unk_c1cb7c:byte
extern unk_c1cb80:byte
extern unk_c1cb84:byte
extern unk_c2ba50:byte
extern unk_c81340:byte
public _ZN11CAutomobile14ProcessControlEv
public loc_6b18a9
public loc_6b190a
public loc_6b193a
public loc_6b196b
public loc_6b1976
public loc_6b198e
public loc_6b1993
public loc_6b19b2
public loc_6b19b7
public loc_6b19cc
public loc_6b19d9
public loc_6b19e9
public loc_6b1a3f
public loc_6b1a49
public loc_6b1a4b
public loc_6b1a6d
public loc_6b1aa1
public loc_6b1af5
public loc_6b1afa
public loc_6b1b33
public loc_6b1b39
public loc_6b1b4b
public loc_6b1b68
public loc_6b1b7e
public loc_6b1cd3
public loc_6b1cec
public loc_6b1cf8
public loc_6b1cfb
public loc_6b1d1e
public loc_6b1d2a
public loc_6b1d4c
public loc_6b1d60
public loc_6b1d87
public loc_6b1d8d
public loc_6b1dee
public loc_6b1df6
public loc_6b1dfd
public loc_6b1e26
public loc_6b1e38
public loc_6b1e59
public loc_6b1e85
public loc_6b1ea1
public loc_6b1ebd
public loc_6b1ed9
public loc_6b1ee5
public loc_6b1ef0
public loc_6b1f12
public loc_6b1f30
public loc_6b1f5b
public loc_6b1f68
public loc_6b1f77
public loc_6b1fd4
public loc_6b1fe4
public loc_6b2006
public loc_6b200f
public loc_6b2026
public loc_6b202d
public loc_6b203f
public loc_6b2054
public loc_6b2069
public loc_6b20d9
public loc_6b20fe
public loc_6b211f
public loc_6b2131
public loc_6b2176
public loc_6b21c5
public loc_6b21cf
public loc_6b21d6
public loc_6b2202
public loc_6b2214
public loc_6b222a
public loc_6b2239
public loc_6b224b
public loc_6b2260
public loc_6b228c
public loc_6b22c0
public loc_6b2306
public loc_6b2312
public loc_6b2315
public loc_6b2349
public loc_6b238d
public loc_6b23a4
public loc_6b23b9
public loc_6b2403
public loc_6b248f
public loc_6b258c
public loc_6b2598
public loc_6b25a2
public loc_6b25cc
public loc_6b25f6
public loc_6b263b
public loc_6b2693
public loc_6b26d3
public loc_6b26eb
public loc_6b2708
public loc_6b2717
public loc_6b273c
public loc_6b2743
public loc_6b2745
public loc_6b274b
public loc_6b2783
public loc_6b2793
public loc_6b2798
public loc_6b2803
public loc_6b2823
public loc_6b2832
public loc_6b2866
public loc_6b2874
public loc_6b2896
public loc_6b28ba
public loc_6b28d6
public loc_6b2928
public loc_6b29a5
public loc_6b29a9
public loc_6b29ea
public loc_6b2a0e
public loc_6b2a26
public loc_6b2a28
public loc_6b2a2e
public loc_6b2a3a
public loc_6b2a60
public loc_6b2a6a
public loc_6b2a90
public loc_6b2aa8
public loc_6b2ab8
public loc_6b2ac0
public loc_6b2afd
public loc_6b2b07
public loc_6b2b2d
public loc_6b2b5f
public loc_6b2b6b
public loc_6b2b82
public loc_6b2b93
public loc_6b2ba5
public loc_6b2bf5
public loc_6b2c40
public loc_6b2c91
public loc_6b2cd6
public loc_6b2cd8
public loc_6b2d0e
public loc_6b2d17
public loc_6b2d2f
public loc_6b2d39
public loc_6b2d51
public loc_6b2d5d
public loc_6b2d70
public loc_6b2d74
public loc_6b2da8
public loc_6b2dae
public loc_6b2dc7
public loc_6b2dcd
public loc_6b2e21
public loc_6b2e29
public loc_6b2e5a
public loc_6b2ed4
public loc_6b2f14
public loc_6b2f3b
public loc_6b2f7b
public loc_6b2f7d
public loc_6b2f9f
public loc_6b3023
public loc_6b3049
public loc_6b30c3
public loc_6b31e5
public loc_6b3260
public loc_6b326b
public loc_6b3296
public loc_6b32a3
public loc_6b32af
public loc_6b32d6
public loc_6b32ec
public loc_6b33c0
public loc_6b33ee
public loc_6b345e
public loc_6b3480
public loc_6b349c
public loc_6b34c8
public loc_6b351a
public loc_6b356a
public loc_6b359f
public loc_6b35bb
public loc_6b35d7
public loc_6b35f3
public loc_6b3628
public loc_6b362f
public loc_6b3652
public loc_6b3655
public loc_6b36b4
public loc_6b36c5
public loc_6b36d4
public loc_6b3740
public loc_6b3775
.text segment byte public use32 'CODE'
_ZN11CAutomobile14ProcessControlEv:
sub esp, 0D8h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 042Fh]
push edi
xor edi, edi
test al, 2
mov byte ptr [esp + 020h], 0
mov dword ptr [esp + 048h], edi
je short loc_6b18a9
mov dword ptr [esp + 048h], 1
loc_6b18a9:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
mov cl, byte ptr [esi + 0429h]
mov dl, byte ptr [esi + 042Ch]
mov dword ptr [esp + 04Ch], eax
mov al, byte ptr [esi + 0868h]
mov bl, 0DFh
and cl, bl
mov byte ptr [esi + 0429h], cl
and al, 0BFh
and dl, 0FDh
lea ecx, [esi + 0138h]
mov word ptr [esi + 086Ah], di
mov byte ptr [esi + 0868h], al
mov byte ptr [esi + 042Ch], dl
call near ptr _ZN21CAEVehicleAudioEntity7ServiceEv
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
je short loc_6b190a
cmp eax, 3
jne near ptr loc_6b1993
loc_6b190a:
mov al, byte ptr [esi + 03BAh]
cmp al, 039h
je short loc_6b193a
cmp al, 03Ah
je short loc_6b193a
test byte ptr [esi + 036h], 0F8h
jne short loc_6b1993
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_6b1993
cmp byte ptr [esi + 0981h], 2
jne short loc_6b1993
loc_6b193a:
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 028h
je short loc_6b1993
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b196b
fld dword ptr [esi + 0E8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b1976
loc_6b196b:
mov ecx, esi
call near ptr _ZN11CAutomobile7IsInAirEv
test al, al
jne short loc_6b1993
loc_6b1976:
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_6b198e
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_6b1993
loc_6b198e:
mov byte ptr [esp + 020h], 1
loc_6b1993:
mov al, byte ptr ds:[unk_96918b]
test al, al
je short loc_6b19b7
test byte ptr [esi + 036h], 0F8h
jne short loc_6b19b7
mov ax, word ptr [esi + 022h]
cmp ax, 01A4h
je short loc_6b19b2
cmp ax, 01B6h
jne short loc_6b19b7
loc_6b19b2:
add dword ptr [esp + 048h], 010h
loc_6b19b7:
mov al, byte ptr ds:[unk_969165]
test al, al
mov ebp, 080000h
jne short loc_6b19cc
test byte ptr [esp + 048h], 010h
je short loc_6b19d9
loc_6b19cc:
or dword ptr [esi + 038Ch], ebp
mov byte ptr [esi + 048Ah], 065h
loc_6b19d9:
test byte ptr [esi + 0429h], 2
je short loc_6b19e9
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessAutoBusDoorsEv
loc_6b19e9:
mov ecx, esi
call near ptr _ZN8CVehicle15ProcessCarAlarmEv
mov ecx, esi
call near ptr _ZN8CVehicle16UpdateClumpAlphaEv
mov ecx, esi
call near ptr _ZN8CVehicle19UpdatePassengerListEv
cmp dword ptr [esi + 0460h], edi
mov al, byte ptr [esi + 042Ch]
je short loc_6b1a49
test al, 020h
jne short loc_6b1a3f
mov dl, byte ptr [esi + 04A8h]
and dl, 7
cmp dl, 5
jne short loc_6b1a3f
mov ecx, dword ptr [esi + 04CCh]
cmp ecx, edi
lea eax, [esi + 04E0h]
mov word ptr [esi + 04DEh], 03E8h
mov dword ptr [eax], ecx
je short loc_6b1a3f
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6b1a3f:
mov al, byte ptr [esi + 042Ch]
or al, 020h
jmp short loc_6b1a4b
loc_6b1a49:
and al, bl
loc_6b1a4b:
mov byte ptr [esi + 042Ch], al
mov al, byte ptr [esi + 0484h]
test al, al
jbe short loc_6b1a6d
mov ecx, esi
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
je short loc_6b1a6d
mov ecx, esi
call near ptr _ZNK8CVehicle14CanPedEnterCarEv
loc_6b1a6d:
mov eax, dword ptr [esi]
lea ecx, [esp + 048h]
push ecx
mov ecx, esi
call dword ptr [eax + 0108h]
test al, al
jne near ptr loc_6b3775
mov cl, byte ptr [esi + 036h]
shr cl, 3
cmp cl, 4
mov byte ptr [esp + 017h], al
mov edi, 03F800000h
je short loc_6b1aa1
cmp cl, 5
jne near ptr loc_6b1ee5
loc_6b1aa1:
test byte ptr [esi + 042Bh], 1
mov byte ptr [esp + 02Bh], 0
jne short loc_6b1afa
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b1afa
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b1afa
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b1afa
mov eax, dword ptr [esi + 07F0h]
cmp eax, edi
jne short loc_6b1af5
cmp eax, edi
jne short loc_6b1af5
cmp eax, edi
jne short loc_6b1af5
cmp eax, edi
je short loc_6b1afa
loc_6b1af5:
mov byte ptr [esp + 02Bh], 1
loc_6b1afa:
cmp dword ptr [esi + 0594h], 4
jne short loc_6b1b4b
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b1b33
mov eax, dword ptr [esi + 0DCh]
test eax, eax
je short loc_6b1b33
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_6b1b33
fld dword ptr ds:[unk_859cd8]
jmp short loc_6b1b39
loc_6b1b33:
fld dword ptr ds:[unk_859048]
loc_6b1b39:
mov dword ptr [esp + 024h], 03B449BA6h
mov dword ptr [esp + 010h], 03DCCCCCDh
jmp short loc_6b1b7e
loc_6b1b4b:
cmp cl, 5
jne short loc_6b1b68
fld dword ptr ds:[unk_859cdc]
mov dword ptr [esp + 024h], 03AC49BA6h
mov dword ptr [esp + 010h], 03C75C28Fh
jmp short loc_6b1b7e
loc_6b1b68:
fld dword ptr ds:[unk_859cd8]
mov dword ptr [esp + 024h], 03A6BEDFBh
mov dword ptr [esp + 010h], 03BA3D70Ah
loc_6b1b7e:
fld dword ptr [esi + 074h]
lea eax, [esi + 074h]
fadd dword ptr [esi + 044h]
mov ecx, eax
fld dword ptr [eax + 4]
fadd dword ptr [esi + 048h]
fld dword ptr [eax + 8]
fadd dword ptr [esi + 04Ch]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx], edx
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
fld dword ptr [esi + 080h]
fadd dword ptr [esi + 050h]
lea ecx, [esi + 080h]
fld dword ptr [esi + 054h]
mov edx, ecx
fadd dword ptr [ecx + 4]
fld dword ptr [esi + 058h]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
mov ebx, dword ptr [esp + 038h]
mov dword ptr [edx], ebx
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
mov ebx, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [edx + 4], ebx
fstp dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 040h]
mov dword ptr [edx + 8], ebx
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 1
fstp st(0)
jne near ptr loc_6b1d1e
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 024h]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 1
fstp st(0)
jne near ptr loc_6b1d1e
fld dword ptr [esi + 0D4h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6b1d1e
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b1cd3
mov eax, dword ptr [esi + 0DCh]
test eax, eax
je short loc_6b1cd3
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 3
je short loc_6b1d1e
loc_6b1cd3:
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_6b1d2a
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6b1cec
mov ecx, offset unk_b6f02c
loc_6b1cec:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6b1cf8
add eax, 030h
jmp short loc_6b1cfb
loc_6b1cf8:
lea eax, [esi + 4]
loc_6b1cfb:
push ecx
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 5
jp short loc_6b1d2a
loc_6b1d1e:
mov al, byte ptr [esp + 02Bh]
test al, al
je near ptr loc_6b1df6
loc_6b1d2a:
mov dl, byte ptr [esi + 0B8h]
inc dl
mov al, dl
mov bl, 0Ah
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esi + 0B8h], dl
ja short loc_6b1d4c
mov al, byte ptr [esp + 02Bh]
test al, al
je near ptr loc_6b1dfd
loc_6b1d4c:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_6b1dee
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_6b1d60:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [eax]
push edx
push eax
call near ptr dummy_424100
add esp, 8
test al, al
jne near ptr loc_6b1dfd
mov al, byte ptr [esp + 02Bh]
test al, al
je short loc_6b1d87
cmp byte ptr [esi + 0B8h], bl
jbe short loc_6b1d8d
loc_6b1d87:
mov byte ptr [esi + 0B8h], bl
loc_6b1d8d:
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], 0
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], 0
mov eax, dword ptr [esp + 040h]
mov dword ptr [esi + 044h], ecx
mov dword ptr [esi + 048h], edx
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], 0
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esp + 040h], 0
mov eax, dword ptr [esp + 040h]
mov dword ptr [esi + 050h], ecx
mov dword ptr [esi + 054h], edx
mov byte ptr [esp + 017h], 1
mov dword ptr [esi + 058h], eax
jmp short loc_6b1dfd
loc_6b1dee:
add eax, 030h
jmp near ptr loc_6b1d60
loc_6b1df6:
mov byte ptr [esi + 0B8h], 0
loc_6b1dfd:
mov ecx, dword ptr [esi + 0384h]
test dword ptr [ecx + 0CCh], 02000000h
je short loc_6b1e26
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_6b1ed9
loc_6b1e26:
mov cx, word ptr [esi + 022h]
cmp cx, 01BFh
je short loc_6b1e38
cmp cx, 01A1h
jne short loc_6b1e59
loc_6b1e38:
mov al, byte ptr [esi + 0960h]
test al, al
jne short loc_6b1e59
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_6b1ed9
loc_6b1e59:
cmp cx, 021Bh
je short loc_6b1ed9
mov al, byte ptr ds:[unk_969152]
test al, al
je short loc_6b1ee5
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b1e85
cmp byte ptr [esi + 0747h], 027h
je short loc_6b1ed9
loc_6b1e85:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b1ea1
cmp byte ptr [esi + 0773h], 027h
je short loc_6b1ed9
loc_6b1ea1:
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b1ebd
cmp byte ptr [esi + 079Fh], 027h
je short loc_6b1ed9
loc_6b1ebd:
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b1ee5
cmp byte ptr [esi + 07CBh], 027h
jne short loc_6b1ee5
loc_6b1ed9:
mov byte ptr [esp + 017h], 0
mov byte ptr [esi + 0B8h], 0
loc_6b1ee5:
xor ebx, ebx
xor ecx, ecx
lea eax, [esi + 08E8h]
nop
loc_6b1ef0:
cmp dword ptr [eax], ebx
je short loc_6b1f12
or byte ptr [esi + 042Ch], 2
mov dl, byte ptr ds:[_ZN6CWorld20bForceProcessControlE]
test dl, dl
jne short loc_6b1f12
mov edx, dword ptr [eax]
mov edx, dword ptr [edx + 01Ch]
shr edx, 5
test dl, 1
jne short loc_6b1f68
loc_6b1f12:
inc ecx
add eax, 4
cmp ecx, 4
jl short loc_6b1ef0
test byte ptr [esi + 042Ch], 2
je short loc_6b1f30
mov byte ptr [esp + 017h], 0
mov byte ptr [esi + 0B8h], 0
loc_6b1f30:
mov eax, dword ptr [esi]
push 031h
push ebx
push ebx
push ebx
push ebx
push ebx
mov ecx, esi
call dword ptr [eax + 0E0h]
mov cl, byte ptr [esi + 036h]
shr cl, 3
test cl, cl
jne short loc_6b1f77
mov ax, word ptr [esi + 022h]
cmp ax, 0197h
je short loc_6b1f5b
cmp ax, 0259h
jne short loc_6b1f77
loc_6b1f5b:
push ebx
mov ecx, esi
call near ptr _ZN11CAutomobile16FireTruckControlEP5CFire
jmp near ptr loc_6b202d
loc_6b1f68:
or dword ptr [esi + 01Ch], 040h
pop edi
pop esi
pop ebp
pop ebx
add esp, 0D8h
ret
loc_6b1f77:
mov ax, word ptr [esi + 022h]
cmp ax, 01B0h
je near ptr loc_6b2026
cmp ax, 0234h
je near ptr loc_6b2026
cmp ax, 01BBh
je short loc_6b200f
cmp ax, 01E6h
je short loc_6b200f
cmp ax, 0196h
je short loc_6b200f
cmp ax, 020Ch
je short loc_6b200f
cmp ax, 0250h
je short loc_6b200f
cmp ax, 0212h
je short loc_6b200f
cmp ax, 020Dh
je short loc_6b2006
cmp ax, 0213h
je short loc_6b2006
test dword ptr [esi + 038Ch], 020000h
je short loc_6b1fd4
mov ecx, esi
call near ptr _ZN11CAutomobile16HydraulicControlEv
jmp short loc_6b202d
loc_6b1fd4:
mov al, byte ptr ds:[unk_96914c]
test al, al
jne short loc_6b1fe4
test byte ptr [esp + 048h], 010h
je short loc_6b202d
loc_6b1fe4:
test cl, cl
jne short loc_6b202d
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_863244]
fnstsw ax
test ah, 041h
jne short loc_6b202d
mov ecx, esi
call near ptr _ZN11CAutomobile16BoostJumpControlEv
jmp short loc_6b202d
loc_6b2006:
mov ecx, esi
call near ptr _ZN11CAutomobile15TowTruckControlEv
jmp short loc_6b202d
loc_6b200f:
push 0BF800000h
mov ecx, esi
call near ptr _ZN11CAutomobile21UpdateMovingCollisionEf
test al, al
je short loc_6b202d
mov byte ptr [esp + 017h], 0
jmp short loc_6b202d
loc_6b2026:
mov ecx, esi
call near ptr _ZN11CAutomobile11TankControlEv
loc_6b202d:
test dword ptr [esi + 038Ch], ebp
je short loc_6b203f
push ebx
mov ecx, esi
call near ptr _ZN11CAutomobile14NitrousControlEa
jmp short loc_6b2069
loc_6b203f:
mov ecx, dword ptr [esi + 0978h]
cmp ecx, ebx
je short loc_6b2054
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0978h], ebx
loc_6b2054:
mov ecx, dword ptr [esi + 097Ch]
cmp ecx, ebx
je short loc_6b2069
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 097Ch], ebx
loc_6b2069:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne near ptr loc_6b20fe
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je short loc_6b20fe
mov al, byte ptr [esi + 04A8h]
mov cl, al
and cl, 7
cmp cl, 1
jne short loc_6b20d9
and al, 0FCh
or al, 4
push -1
mov byte ptr [esi + 04A8h], al
mov word ptr [esi + 04DEh], 01B58h
call near ptr _Z13FindPlayerPedi
push -1
push 0BB8h
push -1
push offset aGa_12
mov dword ptr [esi + 04E0h], eax
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 014h
jmp short loc_6b20fe
loc_6b20d9:
cmp cl, 2
jne short loc_6b20fe
push -1
push 0BB8h
and al, 0FDh
or al, 5
push -1
push offset aGa_12
mov byte ptr [esi + 04A8h], al
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
loc_6b20fe:
mov al, byte ptr [esp + 017h]
test al, al
je short loc_6b211f
mov ecx, esi
call near ptr _ZN9CPhysical11SkipPhysicsEv
and byte ptr [esi + 042Bh], 0DEh
mov dword ptr [esi + 08A4h], edi
jmp near ptr loc_6b2ba5
loc_6b211f:
test byte ptr [esi + 042Bh], 1
jne short loc_6b2131
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx + 05Ch]
loc_6b2131:
fld dword ptr [esi + 0D8h]
mov eax, dword ptr [esi + 01Ch]
mov ebx, dword ptr [esi + 040h]
shr eax, 0Ch
fcomp dword ptr ds:[fZero]
and al, 1
shr ebx, 8
mov byte ptr [esp + 044h], al
fnstsw ax
and bl, 1
mov byte ptr [esp + 01Ch], 0
test ah, 041h
jne short loc_6b2176
fld dword ptr [esi + 0E8h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6b2176
mov byte ptr [esp + 01Ch], 1
loc_6b2176:
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
cmp word ptr [esi + 022h], 01CCh
jne short loc_6b21cf
mov ecx, dword ptr ds:[unk_a9b7f8]
movsx eax, word ptr [ecx + 04Ah]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 044h]
push edx
push ecx
lea edx, [esi + 094Ch]
push edx
push eax
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr14GetBoatPointerEh
push eax
mov ecx, esi
call near ptr _ZN8CVehicle18ProcessBoatControlEP17tBoatHandlingDataRfbb
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_6b21c5
or eax, 08000000h
mov dword ptr [esi + 040h], eax
jmp short loc_6b21d6
loc_6b21c5:
and eax, 0F7FFFFFFh
mov dword ptr [esi + 040h], eax
jmp short loc_6b21d6
loc_6b21cf:
mov ecx, esi
call near ptr _ZN11CAutomobile15ProcessBuoyancyEv
loc_6b21d6:
test bl, bl
jne short loc_6b2239
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_6b2239
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6b2202
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b2202
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed17ResetPlayerBreathEv
jmp short loc_6b2239
loc_6b2202:
mov al, byte ptr [esi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_6b2239
lea edi, [esi + 0464h]
loc_6b2214:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_6b222a
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b222a
mov ecx, dword ptr [edi]
call near ptr _ZN10CPlayerPed17ResetPlayerBreathEv
loc_6b222a:
movzx eax, byte ptr [esi + 0488h]
inc ebx
add edi, 4
cmp ebx, eax
jl short loc_6b2214
loc_6b2239:
cmp word ptr [esi + 022h], 01D0h
jne short loc_6b224b
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0110h]
loc_6b224b:
mov al, byte ptr [esi + 0868h]
test al, al
js short loc_6b228c
lea eax, [esi + 07D4h]
mov ecx, 4
loc_6b2260:
fld dword ptr [eax + 0A4h]
add eax, 4
dec ecx
fdiv dword ptr [eax + 0B0h]
fsubr dword ptr ds:[fOne]
fld dword ptr [eax - 4]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [eax - 4]
fstp st(0)
jne short loc_6b2260
loc_6b228c:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0118h]
xor ebp, ebp
lea ecx, [esi + 0810h]
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 044h], ebp
lea edi, [esp + 08Ch]
mov dword ptr [esp + 018h], ecx
lea ebx, [esi + 072Ch]
jmp short loc_6b22c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b22c0:
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx - 03Ch]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b2349
mov eax, dword ptr [esp + 010h]
mov byte ptr [eax + esi*1 + 0824h], 0
movzx ecx, byte ptr [ebx + 01Bh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c15GetSkidmarkTypeEj
cmp eax, 2
mov edx, dword ptr [esp + 018h]
mov dword ptr [edx], eax
jne short loc_6b2306
mov eax, dword ptr [esp + 010h]
mov byte ptr [eax + esi*1 + 0824h], 1
loc_6b2306:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6b2312
add eax, 030h
jmp short loc_6b2315
loc_6b2312:
lea eax, [esi + 4]
loc_6b2315:
fld dword ptr [ebx - 8]
mov ecx, edi
fsub dword ptr [eax]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
fld dword ptr [ebx - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
jmp short loc_6b23b9
loc_6b2349:
mov eax, dword ptr [esp + 04Ch]
test byte ptr [eax + 7], 1
mov ecx, eax
mov edx, dword ptr [ecx + 010h]
je short loc_6b238d
lea eax, [edx + ebp*1]
mov ecx, eax
mov ebp, dword ptr [ecx]
mov edx, edi
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ebp
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
fld dword ptr [edi + 8]
fsub dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 014h]
push edi
push eax
lea edx, [esp + 034h]
fstp dword ptr [edi + 8]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ebp, dword ptr [esp + 050h]
jmp short loc_6b23a4
loc_6b238d:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 014h]
lea edx, [edx + ecx*1 + 010h]
push edx
push eax
lea eax, [esp + 058h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
loc_6b23a4:
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [ecx + 8], eax
loc_6b23b9:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
add edx, 4
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 01Ch]
add ebp, 024h
inc eax
add edx, 020h
add ebx, 02Ch
add edi, 0Ch
cmp ebp, 090h
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 044h], ebp
mov dword ptr [esp + 01Ch], edx
jl near ptr loc_6b22c0
lea ecx, [esi + 08F8h]
lea ebx, [esi + 08E8h]
mov dword ptr [esp + 01Ch], ecx
xor edi, edi
loc_6b2403:
sub esp, 0Ch
lea edx, [esp + edi*1 + 098h]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
lea eax, [esp + 05Ch]
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
lea ebp, [esp + edi*1 + 05Ch]
mov ecx, ebp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
cmp dword ptr [ebx], 0
je short loc_6b248f
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [ebx]
lea edx, [esp + 038h]
push edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [ebp]
fsub dword ptr [eax]
fstp dword ptr [ebp]
fld dword ptr [esp + edi*1 + 060h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + edi*1 + 060h]
fld dword ptr [esp + edi*1 + 064h]
fsub dword ptr [eax + 8]
mov dword ptr [ebx], 0
fstp dword ptr [esp + edi*1 + 064h]
loc_6b248f:
mov ecx, dword ptr [esp + 01Ch]
add edi, 0Ch
add ecx, 0Ch
add ebx, 4
cmp edi, 030h
mov dword ptr [esp + 01Ch], ecx
jl near ptr loc_6b2403
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
mov al, byte ptr [esi + 042Bh]
test al, 020h
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
je near ptr loc_6b2693
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2693
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp near ptr loc_6b2693
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2693
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne near ptr loc_6b2693
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 010h
je near ptr loc_6b2693
test byte ptr [esi + 036h], 0F8h
jne short loc_6b25a2
mov ecx, dword ptr [esi + 0384h]
test byte ptr [ecx + 0CCh], 2
jne short loc_6b25a2
mov edi, dword ptr [esi + 0870h]
test edi, edi
jbe short loc_6b2598
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
cmp edi, eax
jbe short loc_6b258c
sub edi, eax
mov dword ptr [esi + 0870h], edi
jmp short loc_6b25a2
loc_6b258c:
mov dword ptr [esi + 0870h], 0
jmp short loc_6b25a2
loc_6b2598:
mov dword ptr [esi + 0870h], 03E8h
loc_6b25a2:
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jnp short loc_6b25cc
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6b2693
loc_6b25cc:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jnp short loc_6b25f6
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6b2693
loc_6b25f6:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 038h]
fld dword ptr [ecx + 014h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 03Ch]
fld dword ptr [ecx + 018h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 040h]
fld dword ptr [esi + 090h]
fcom dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 5
jnp short loc_6b263b
fstp st(0)
fld dword ptr ds:[unk_8598b0]
loc_6b263b:
fmul dword ptr ds:[unk_871028]
mov eax, dword ptr [esp + 038h]
sub esp, 0Ch
mov edx, esp
fld st(0)
mov dword ptr [edx], eax
fmul dword ptr [ecx + 020h]
mov eax, dword ptr [esp + 04Ch]
sub esp, 0Ch
fstp dword ptr [esp + 044h]
fld st(0)
fmul dword ptr [ecx + 024h]
fstp dword ptr [esp + 048h]
fmul dword ptr [ecx + 028h]
mov ecx, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
mov ecx, esp
mov dword ptr [ecx], edx
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6b2693:
mov eax, dword ptr [esi + 0384h]
fld dword ptr [esi + 04A0h]
fmul dword ptr [eax + 094h]
mov cl, byte ptr [esi + 0961h]
lea edi, [esi + 07F4h]
mov edx, edi
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov byte ptr [esi + 0962h], cl
mov byte ptr [esi + 0960h], 0
mov byte ptr [esi + 0961h], 0
fstp dword ptr [esp + 04Ch]
xor ecx, ecx
loc_6b26d3:
fld dword ptr [edx - 020h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b26eb
mov dword ptr [edx], 040800000h
jmp short loc_6b2717
loc_6b26eb:
fld dword ptr [edx]
fsub dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b2708
fstp st(0)
fld dword ptr ds:[fZero]
loc_6b2708:
fst dword ptr [edx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b274b
loc_6b2717:
inc byte ptr [esi + 0960h]
mov eax, dword ptr [esi + 0384h]
mov al, byte ptr [eax + 074h]
cmp al, 034h
je short loc_6b2745
cmp al, 046h
je short loc_6b273c
cmp al, 052h
jne short loc_6b274b
cmp ecx, 1
je short loc_6b2745
cmp ecx, 3
jmp short loc_6b2743
loc_6b273c:
test ecx, ecx
je short loc_6b2745
cmp ecx, 2
loc_6b2743:
jne short loc_6b274b
loc_6b2745:
inc byte ptr [esi + 0961h]
loc_6b274b:
inc ecx
add edx, 4
cmp ecx, 4
jl near ptr loc_6b26d3
test dword ptr [esi + 038Ch], 080000h
mov byte ptr [esp + 01Ch], 0
je short loc_6b2783
fld dword ptr [esi + 08A4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b2783
mov byte ptr [esp + 01Ch], 2
jmp short loc_6b2798
loc_6b2783:
test byte ptr [esp + 048h], 1
jne short loc_6b2793
mov al, byte ptr ds:[unk_96914c]
test al, al
je short loc_6b2798
loc_6b2793:
mov byte ptr [esp + 01Ch], 1
loc_6b2798:
test byte ptr [esi + 0428h], 010h
mov dword ptr [esp + 010h], 0
je short loc_6b2803
mov eax, dword ptr [esi + 0384h]
test dword ptr [eax + 0CCh], 06000000h
jne short loc_6b2803
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
mov dl, byte ptr [esi + 0961h]
push ecx
lea ecx, [esi + 080Ch]
push edx
push ecx
lea edx, [esi + 0808h]
push edx
lea ecx, [esp + 034h]
push ecx
lea edx, [esi + 04B8h]
push edx
lea ecx, [esi + 04B4h]
push ecx
lea edx, [esi + 049Ch]
push edx
lea ecx, [eax + 02Ch]
call near ptr _ZN13cTransmission26CalculateDriveAccelerationERKfRhRfS1_PfS4_hh
fdiv dword ptr [esi + 094h]
fstp dword ptr [esp + 010h]
loc_6b2803:
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 018h
jne short loc_6b2823
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esi + 08A0h]
fmul dword ptr [ecx + 028h]
fmul dword ptr ds:[unk_c1bfec]
jmp short loc_6b2832
loc_6b2823:
mov edx, dword ptr [esi + 0384h]
fld dword ptr ds:[unk_c1bfec]
fmul dword ptr [edx + 028h]
loc_6b2832:
fmul dword ptr ds:[unk_858c84]
mov al, byte ptr ds:[unk_96914c]
test al, al
fdiv dword ptr [esi + 094h]
fstp dword ptr [esp + 018h]
jne short loc_6b2866
cmp word ptr [esi + 022h], 021Bh
jne short loc_6b2874
fld dword ptr [esi + 0994h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_6b2874
loc_6b2866:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 018h]
loc_6b2874:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je short loc_6b28d6
mov al, byte ptr [esp + 048h]
test al, 1
mov cl, byte ptr ds:[unk_96914c]
jne short loc_6b2896
test cl, cl
je short loc_6b28d6
loc_6b2896:
test al, 2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esp + 010h]
jne short loc_6b28ba
test cl, cl
je short loc_6b28d6
loc_6b28ba:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859918]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esp + 010h]
loc_6b28d6:
fld dword ptr ds:[unk_8d3214]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2a3a
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2a28
fld dword ptr [edi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b2928
fld dword ptr [esi + 07F8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2a28
loc_6b2928:
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6b2a28
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 8]
mov ecx, offset g_surfaceInfos
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
lea eax, [esp + 0BCh]
push eax
mov byte ptr [esp + 0E0h], 03Ch
faddp st(1), st(0)
mov byte ptr [esp + 0E3h], 1
fstp dword ptr [esp + 020h]
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d3214]
fmul dword ptr ds:[unk_858b90]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b29a5
fstp st(0)
mov dword ptr [esp + 044h], 03F800000h
jmp short loc_6b29a9
loc_6b29a5:
fstp dword ptr [esp + 044h]
loc_6b29a9:
fld dword ptr [esp + 044h]
call near ptr __CIasin
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 0A0h]
fmul dword ptr ds:[unk_8595ec]
fdivp st(1), st(0)
fld dword ptr [esi + 0494h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_6b29ea
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_6b2a26
loc_6b29ea:
fld dword ptr [esi + 0494h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b2a0e
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_85901c]
fnstsw ax
test ah, 5
jnp short loc_6b2a26
loc_6b2a0e:
test byte ptr [esi + 0428h], 020h
jne short loc_6b2a26
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b2a2e
loc_6b2a26:
fstp st(0)
loc_6b2a28:
fld dword ptr ds:[fOne]
loc_6b2a2e:
fmul dword ptr [esi + 0494h]
fstp dword ptr [esi + 0494h]
loc_6b2a3a:
mov eax, dword ptr [esi + 038Ch]
mov edi, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 04Ch]
mov ebx, eax
shr ebx, 017h
and bl, 1
jne short loc_6b2a90
test al, 020h
je short loc_6b2a60
mov dword ptr [esp + 010h], 0C479C000h
jmp short loc_6b2a6a
loc_6b2a60:
mov edx, dword ptr [esi + 0494h]
mov dword ptr [esp + 010h], edx
loc_6b2a6a:
mov eax, dword ptr [esp + 018h]
push 1
push ebp
push edi
push eax
mov eax, dword ptr [esp + 020h]
lea ecx, [esp + 09Ch]
push ecx
lea edx, [esp + 070h]
push edx
push eax
push 2
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb
loc_6b2a90:
mov eax, dword ptr [esi + 038Ch]
test al, 020h
je short loc_6b2aa8
fld dword ptr [esi + 0494h]
fchs
fstp dword ptr [esp + 010h]
jmp short loc_6b2ac0
loc_6b2aa8:
test al, 040h
je short loc_6b2ab8
mov ecx, dword ptr [esi + 0498h]
mov dword ptr [esp + 010h], ecx
jmp short loc_6b2ac0
loc_6b2ab8:
mov dword ptr [esp + 010h], 0C479C000h
loc_6b2ac0:
mov edx, dword ptr [esp + 018h]
push 0
push ebp
push edi
push edx
mov edx, dword ptr [esp + 020h]
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 070h]
push ecx
push edx
push 3
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb
test bl, bl
je short loc_6b2b2d
test byte ptr [esi + 038Ch], 020h
je short loc_6b2afd
mov dword ptr [esp + 010h], 0C479C000h
jmp short loc_6b2b07
loc_6b2afd:
mov eax, dword ptr [esi + 0494h]
mov dword ptr [esp + 010h], eax
loc_6b2b07:
mov ecx, dword ptr [esp + 018h]
push 1
push ebp
push edi
push ecx
mov ecx, dword ptr [esp + 020h]
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 070h]
push eax
push ecx
push 2
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile19ProcessCarWheelPairEiifP7CVectorS1_fffb
loc_6b2b2d:
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
jne short loc_6b2b6b
test dword ptr [esi + 038Ch], 020000h
jne short loc_6b2b5f
mov al, byte ptr ds:[unk_96914c]
test al, al
jne short loc_6b2b5f
test byte ptr [esp + 048h], 010h
jne short loc_6b2b5f
mov al, 1
mov ecx, esi
push eax
call near ptr _ZN8CVehicle19ProcessSirenAndHornEb
jmp short loc_6b2b93
loc_6b2b5f:
xor al, al
mov ecx, esi
push eax
call near ptr _ZN8CVehicle19ProcessSirenAndHornEb
jmp short loc_6b2b93
loc_6b2b6b:
mov cx, word ptr [esi + 045Ch]
test cx, cx
je short loc_6b2b82
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_6b2b82
cmp al, 5
jne short loc_6b2b93
loc_6b2b82:
mov eax, dword ptr [esi + 0514h]
test eax, eax
jbe short loc_6b2b93
dec eax
mov dword ptr [esi + 0514h], eax
loc_6b2b93:
cmp word ptr [esi + 022h], 01D0h
je short loc_6b2ba5
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0110h]
loc_6b2ba5:
mov eax, dword ptr [esp + 020h]
push eax
mov ecx, esi
call near ptr _ZN11CAutomobile26ProcessCarOnFireAndExplodeEh
mov al, byte ptr [esi + 042Dh]
test al, al
jns short loc_6b2bf5
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and ecx, 7
cmp cl, 5
jne short loc_6b2bf5
mov ecx, esi
call near ptr _ZNK8CVehicle9UsesSirenEv
test al, al
je short loc_6b2bf5
cmp word ptr [esi + 022h], 01A7h
je short loc_6b2bf5
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne short loc_6b2bf5
push esi
call near ptr _ZN6CCarAI22MakeWayForCarWithSirenEP8CVehicle
add esp, 4
loc_6b2bf5:
fld dword ptr [esi + 04Ch]
mov dword ptr [esp + 018h], 0
fld dword ptr [esi + 048h]
mov dword ptr [esp + 024h], 0
fld dword ptr [esi + 044h]
mov dword ptr [esp + 010h], 0
fld st(0)
xor ebx, ebx
fmul st(0), st(1)
lea edi, [esi + 07D4h]
fld st(2)
lea ebp, [esi + 0747h]
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 044h]
fstp st(0)
fstp st(0)
fstp st(0)
mov edi, edi
loc_6b2c40:
fld dword ptr [edi + 010h]
fsub dword ptr [edi]
fst dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_6b2c91
test byte ptr [esp + 048h], 8
jne short loc_6b2c91
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[unk_863244]
fnstsw ax
test ah, 041h
jne short loc_6b2c91
push ebx
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6b2c91
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], edx
loc_6b2c91:
fld dword ptr [edi]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b2cd8
test byte ptr [esi + 036h], 0F8h
jne short loc_6b2cd8
movzx eax, byte ptr [ebp]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__getRoughness
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6b2cd6
fstp dword ptr [esp + 024h]
jmp short loc_6b2cd8
loc_6b2cd6:
fstp st(0)
loc_6b2cd8:
fld dword ptr [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6b2d5d
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_6b2d0e
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_6b2d5d
loc_6b2d0e:
test ebx, ebx
je short loc_6b2d17
cmp ebx, 2
jne short loc_6b2d2f
loc_6b2d17:
mov ecx, dword ptr [esi + 0384h]
movzx edx, byte ptr [ecx]
imul edx, edx, 0E0h
cmp byte ptr [edx + unk_c2ba50], 052h
jne short loc_6b2d51
loc_6b2d2f:
cmp ebx, 1
je short loc_6b2d39
cmp ebx, 3
jne short loc_6b2d5d
loc_6b2d39:
mov eax, dword ptr [esi + 0384h]
movzx ecx, byte ptr [eax]
imul ecx, ecx, 0E0h
cmp byte ptr [ecx + unk_c2ba50], 046h
je short loc_6b2d5d
loc_6b2d51:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_8d349c]
jmp short loc_6b2d70
loc_6b2d5d:
cmp dword ptr [edi + 0194h], 1
jne short loc_6b2d74
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_8d3498]
loc_6b2d70:
fstp dword ptr [esp + 010h]
loc_6b2d74:
mov edx, dword ptr [edi]
mov eax, dword ptr ds:[unk_870fd0]
mov dword ptr [edi + 010h], edx
mov dword ptr [edi], eax
inc ebx
add edi, 4
add ebp, 02Ch
cmp ebx, 4
jl near ptr loc_6b2c40
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esp + 010h]
cmp byte ptr [ecx + 074h], 034h
jne short loc_6b2da8
fmul dword ptr ds:[unk_858c84]
jmp short loc_6b2dae
loc_6b2da8:
fmul dword ptr ds:[unk_858b8c]
loc_6b2dae:
fst dword ptr [esp + 010h]
fcomp dword ptr [esi + 04BCh]
fnstsw ax
test ah, 5
jp short loc_6b2dc7
fld dword ptr ds:[unk_8d34a4]
jmp short loc_6b2dcd
loc_6b2dc7:
fld dword ptr ds:[unk_8d34a0]
loc_6b2dcd:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esi + 04BCh]
faddp st(1), st(0)
fstp dword ptr [esi + 04BCh]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and edx, 07FFh
cmp edx, 0320h
jbe short loc_6b2e29
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_871268]
fnstsw ax
test ah, 1
jne short loc_6b2e21
mov dword ptr [esp + 018h], 0
loc_6b2e21:
mov dword ptr [esp + 024h], 0
loc_6b2e29:
test byte ptr [esp + 048h], 8
jne near ptr loc_6b2f7d
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b2e5a
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2f7d
loc_6b2e5a:
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6b2f7d
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_86cd7c]
fnstsw ax
test ah, 041h
jne near ptr loc_6b2f7b
fsqrt
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fdiv dword ptr [esi + 08Ch]
fnstsw ax
test ah, 041h
jne short loc_6b2f14
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_871264]
fadd dword ptr ds:[unk_858628]
fld dword ptr ds:[unk_859f80]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b2ed4
fstp st(0)
fld dword ptr ds:[unk_859f80]
loc_6b2ed4:
call near ptr __ftol2
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871260]
mov byte ptr [esp + 044h], al
movzx eax, al
mov dword ptr [esp + 020h], eax
fidiv dword ptr [esp + 020h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 044h]
push 0
push ecx
push eax
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
jmp short loc_6b2f7d
loc_6b2f14:
fmul dword ptr [esp + 024h]
fmul dword ptr ds:[unk_871264]
fadd dword ptr ds:[unk_858a10]
fld dword ptr ds:[fTrainPlaneLODDistance]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6b2f3b
fstp st(0)
fld dword ptr ds:[fTrainPlaneLODDistance]
loc_6b2f3b:
call near ptr __ftol2
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86cd78]
movzx edx, al
mov dword ptr [esp + 020h], edx
mov byte ptr [esp + 044h], al
fidiv dword ptr [esp + 020h]
call near ptr __ftol2
mov ecx, dword ptr [esp + 044h]
push 0
push ecx
push eax
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
jmp short loc_6b2f7d
loc_6b2f7b:
fstp st(0)
loc_6b2f7d:
mov cl, byte ptr [esi + 042Bh]
mov al, byte ptr [esi + 0429h]
and cl, 0DEh
test al, 020h
mov byte ptr [esi + 042Bh], cl
jne short loc_6b2f9f
push esi
call near ptr sub_42ce40
add esp, 4
loc_6b2f9f:
test dword ptr [esi + 038Ch], 020000h
je near ptr loc_6b31e5
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp near ptr loc_6b31e5
mov dl, byte ptr [esi + 036h]
shr dl, 3
cmp dl, 3
jne short loc_6b3049
movsx eax, byte ptr [esi + 048Bh]
lea ecx, [eax + eax*4]
shl ecx, 3
fld dword ptr [ecx + unk_c1cb78]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6b3023
fld dword ptr [ecx + unk_c1cb7c]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je near ptr loc_6b30c3
loc_6b3023:
fld dword ptr [ecx + unk_c1cb80]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6b3049
fld dword ptr [ecx + unk_c1cb84]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_6b30c3
loc_6b3049:
test dl, dl
jne near ptr loc_6b31e5
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je near ptr loc_6b31e5
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6b31e5
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
mov ecx, edi
call near ptr _ZN4CPad18GetCarGunLeftRightEv
movsx edx, ax
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fabs
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne near ptr loc_6b31e5
mov ecx, edi
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fabs
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 5
jp near ptr loc_6b31e5
loc_6b30c3:
mov edi, dword ptr [esi + 014h]
fld dword ptr [esi + 058h]
fmul dword ptr [edi + 018h]
fld dword ptr [esi + 054h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [edi + 010h]
fmul dword ptr [esi + 050h]
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_8d3210]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fst dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fmul dword ptr ds:[unk_8d320c]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 090h]
mov dword ptr [esp + 01Ch], ecx
fsub dword ptr [esp + 024h]
lea edx, [esi + 0A4h]
fld dword ptr [edi + 020h]
push edx
fmul dword ptr ds:[fMinusOne]
lea eax, [esp + 054h]
fld dword ptr [edi + 024h]
push edi
fmul dword ptr ds:[fMinusOne]
push eax
fld dword ptr [edi + 028h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 04Ch]
fld st(2)
fmul st(0), st(2)
fstp dword ptr [esp + 038h]
fld st(2)
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fxch st(1)
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 044h]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 04Ch]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [edi]
fadd dword ptr [eax]
mov ecx, esp
fstp dword ptr [esp + 038h]
fld dword ptr [eax + 4]
fadd dword ptr [edi + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 048h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6b31e5:
mov ecx, dword ptr [esi + 04C4h]
test ecx, ecx
je near ptr loc_6b32af
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 050h
jne near ptr loc_6b32a3
fld dword ptr [ecx + 044h]
xor bl, bl
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3260
fld dword ptr [ecx + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3260
fld dword ptr [ecx + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3260
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86cd7c]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_6b326b
loc_6b3260:
push 0
push 0
mov bl, 1
call near ptr sub_6e0050
loc_6b326b:
push 0
push 0
mov ecx, esi
call near ptr sub_6dfc50
mov ecx, dword ptr [esi + 04C4h]
test ecx, ecx
je short loc_6b32ec
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 050h
jne short loc_6b32ec
test bl, bl
je short loc_6b3296
push 1
push 0
call near ptr sub_6e0050
loc_6b3296:
push 1
push 0
mov ecx, esi
call near ptr sub_6dfc50
jmp short loc_6b32ec
loc_6b32a3:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0F8h]
jmp short loc_6b32ec
loc_6b32af:
mov ecx, dword ptr [esi + 04C8h]
test ecx, ecx
lea edi, [esi + 04C8h]
je short loc_6b32ec
mov al, byte ptr [ecx + 036h]
and al, 0F8h
cmp al, 050h
je short loc_6b32d6
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
jmp short loc_6b32ec
loc_6b32d6:
cmp dword ptr [ecx + 04C4h], esi
jne short loc_6b32ec
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_6b32ec:
mov eax, dword ptr [esi + 040h]
test al, 4
je near ptr loc_6b33c0
test al, 8
je near ptr loc_6b33c0
mov dword ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 02Ch], 0
mov eax, dword ptr [esp + 02Ch]
lea edx, [esi + 050h]
mov dword ptr [edx], eax
mov dword ptr [esp + 030h], 0
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 034h], 0
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 8], eax
mov dword ptr [esp + 02Ch], 0
mov edx, dword ptr [esp + 02Ch]
lea ecx, [esi + 05Ch]
mov dword ptr [ecx], edx
mov dword ptr [esp + 030h], 0
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 034h], 0
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
mov dword ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
lea eax, [esi + 068h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
jmp near ptr loc_6b362f
loc_6b33c0:
mov al, byte ptr [esp + 017h]
test al, al
jne near ptr loc_6b362f
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6b33ee
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 028h
jne near ptr loc_6b362f
loc_6b33ee:
fld dword ptr [esi + 044h]
lea ebx, [esi + 044h]
fabs
fcomp dword ptr ds:[unk_858b4c]
fnstsw ax
test ah, 5
jp near ptr loc_6b362f
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr ds:[unk_858b4c]
fnstsw ax
test ah, 5
jp near ptr loc_6b362f
fld dword ptr [esi + 04Ch]
fabs
fcomp dword ptr ds:[unk_858b4c]
fnstsw ax
test ah, 5
jp near ptr loc_6b362f
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b345e
mov edi, dword ptr [esi + 0DCh]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je near ptr loc_6b362f
loc_6b345e:
mov ecx, dword ptr [esi + 0594h]
cmp ecx, 4
jne short loc_6b3480
fld dword ptr [esi + 0994h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6b362f
loc_6b3480:
cmp ecx, 3
jne short loc_6b349c
fld dword ptr [esi + 0998h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6b362f
loc_6b349c:
mov cx, word ptr [esi + 086Ch]
movzx eax, cx
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6b34c8
cmp cx, word ptr [esi + 086Eh]
jne near ptr loc_6b362f
loc_6b34c8:
mov eax, dword ptr [esi + 040h]
test ah, 1
jne near ptr loc_6b362f
mov ecx, dword ptr [esi + 04C4h]
test ecx, ecx
je short loc_6b351a
fld dword ptr [ecx + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6b362f
fld dword ptr [ecx + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6b362f
fld dword ptr [ecx + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6b362f
loc_6b351a:
fld dword ptr [esi + 07E4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jnp short loc_6b356a
fld dword ptr [esi + 07E8h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jnp short loc_6b356a
fld dword ptr [esi + 07ECh]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jnp short loc_6b356a
fld dword ptr [esi + 07F0h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6b362f
loc_6b356a:
cmp word ptr [esi + 022h], 021Bh
je near ptr loc_6b3628
mov al, byte ptr ds:[unk_969152]
test al, al
je short loc_6b35f3
fld dword ptr [esi + 07E4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b359f
cmp byte ptr [esi + 0747h], 027h
je near ptr loc_6b3628
loc_6b359f:
fld dword ptr [esi + 07E8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b35bb
cmp byte ptr [esi + 0773h], 027h
je short loc_6b3628
loc_6b35bb:
fld dword ptr [esi + 07ECh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b35d7
cmp byte ptr [esi + 079Fh], 027h
je short loc_6b3628
loc_6b35d7:
fld dword ptr [esi + 07F0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b35f3
cmp byte ptr [esi + 07CBh], 027h
je short loc_6b3628
loc_6b35f3:
mov dword ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [ebx], ecx
mov dword ptr [esp + 034h], 0
mov eax, dword ptr [esp + 034h]
mov dword ptr [ebx + 4], edx
mov dword ptr [ebx + 8], eax
mov dword ptr [esi + 058h], 0
jmp short loc_6b362f
loc_6b3628:
mov byte ptr [esi + 0B8h], 0
loc_6b362f:
fld dword ptr ds:[unk_c81340]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b36c5
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6b3652
add eax, 030h
jmp short loc_6b3655
loc_6b3652:
lea eax, [esi + 4]
loc_6b3655:
fld dword ptr ds:[unk_c81340]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], ecx
fstp dword ptr [esp + 044h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 040h], eax
call near ptr _rand
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 044h]
fadd dword ptr [esp + 040h]
je short loc_6b36b4
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_6b36c5
loc_6b36b4:
mov edx, dword ptr [esp + 038h]
fstp dword ptr [esi + 0Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
loc_6b36c5:
cmp word ptr [esi + 022h], 0214h
jne short loc_6b36d4
mov ecx, esi
call near ptr _ZN11CAutomobile16ProcessHarvesterEv
loc_6b36d4:
cmp word ptr [esi + 022h], 01B0h
jne near ptr loc_6b3775
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3740
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3740
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3740
fld dword ptr [esi + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3740
fld dword ptr [esi + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6b3740
fld dword ptr [esi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6b3775
loc_6b3740:
mov eax, 03F800000h
mov dword ptr [esi + 0618h], eax
mov dword ptr [esi + 061Ch], eax
mov dword ptr [esi + 0624h], eax
mov dword ptr [esi + 0628h], eax
mov dword ptr [esi + 0630h], eax
mov dword ptr [esi + 0634h], eax
mov dword ptr [esi + 063Ch], eax
mov dword ptr [esi + 0640h], eax
loc_6b3775:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0D8h
ret
.text ends
end
