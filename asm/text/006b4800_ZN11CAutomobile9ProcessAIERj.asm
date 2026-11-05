.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Magnitude:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z15FindPlayerSpeedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CAutomobile13ScanForCrimesEv:near
extern _ZN13cTransmission25CalculateGearForSimpleCarEfRh:near
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN4CPad12GetHandBrakeEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad17GetSteeringUpDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CCarAI11UpdateCarAIEP8CVehicle:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb:near
extern _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle:near
extern _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle:near
extern _ZN8CVehicle18DoDriveByShootingsEv:near
extern _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f:near
extern _ZN8CVehicle24bDisableRemoteDetonationE:byte
extern _ZN8CVehicle33bDisableRemoteDetonationOnContactE:byte
extern _ZN8CWeather8WetRoadsE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _ZNK11CAutomobile22RcbanditCheckHitWheelsEv:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _max:near
extern _max_0:near
extern dotProduct:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_surfaceInfos:byte
extern sub_41d350:near
extern sub_42fc40:near
extern sub_4f4ce0:near
extern sub_563fd0:near
extern sub_6a3820:near
extern sub_6a4af0:near
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858c58:byte
extern unk_858ee8:byte
extern unk_858f0c:byte
extern unk_858f44:byte
extern unk_859a94:byte
extern unk_870fd0:byte
extern unk_87102c:byte
extern unk_871034:byte
extern unk_871038:byte
extern unk_87103c:byte
extern unk_871040:byte
extern unk_8d3138:byte
extern unk_96914c:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_b7ce48:byte
extern unk_b7ce98:byte
public _ZN11CAutomobile9ProcessAIERj
public loc_6b4841
public loc_6b4881
public loc_6b4883
public loc_6b48a7
public loc_6b4923
public loc_6b4930
public loc_6b495f
public loc_6b4964
public loc_6b497f
public loc_6b4986
public loc_6b49ea
public loc_6b4a0c
public loc_6b4a12
public loc_6b4a32
public loc_6b4a53
public loc_6b4a65
public loc_6b4a6b
public loc_6b4a95
public loc_6b4b00
public loc_6b4b85
public loc_6b4b8a
public loc_6b4b95
public loc_6b4bb0
public loc_6b4bf0
public loc_6b4c24
public loc_6b4c45
public loc_6b4c5e
public loc_6b4c8d
public loc_6b4ca0
public loc_6b4cba
public loc_6b4ccf
public loc_6b4cd7
public loc_6b4cf8
public loc_6b4d0d
public loc_6b4d56
public loc_6b4d68
public loc_6b4da7
public loc_6b4de1
public loc_6b4e05
public loc_6b4e14
public loc_6b4e5c
public loc_6b4e6e
public loc_6b4f67
public loc_6b4fa8
public loc_6b4fd6
public loc_6b4fd8
public loc_6b500f
public loc_6b5050
public loc_6b5076
public loc_6b5078
public loc_6b50ad
public loc_6b50e0
public loc_6b511e
public loc_6b5144
public loc_6b5146
public loc_6b51ae
public loc_6b51cc
public loc_6b528b
public loc_6b52a1
public loc_6b52e8
public loc_6b5316
public loc_6b5340
public loc_6b536a
public loc_6b539c
public loc_6b5439
public loc_6b5487
public loc_6b549a
public loc_6b54a9
public loc_6b54b8
public loc_6b54c7
public loc_6b5508
public loc_6b550e
public loc_6b5523
public loc_6b555b
public loc_6b5561
public loc_6b5596
public loc_6b559c
public loc_6b55cc
public loc_6b565a
public loc_6b566a
public loc_6b5682
public loc_6b5688
public loc_6b56b2
public loc_6b56cf
public loc_6b5706
public loc_6b5718
.text segment byte public use32 'CODE'
_ZN11CAutomobile9ProcessAIERj:
sub esp, 0A4h
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr _ZN7CEntity11GetColModelEv
mov dl, byte ptr [esi + 03DBh]
mov ebp, eax
mov al, byte ptr [esi + 0424h]
and dl, 0FCh
test al, al
mov dword ptr [esp + 014h], ebp
mov byte ptr [esi + 03DBh], dl
jl short loc_6b4841
movsx eax, al
mov cl, byte ptr [eax + _ZN17CVehicleRecording9bUseCarAIE]
test cl, cl
db 0Fh,084h,0C5h,0Eh,00h,00h ; je 0x6b5706
loc_6b4841:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_6b4964
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
je near ptr loc_6b4964
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_6b4881
mov eax, dword ptr [eax]
jmp short loc_6b4883
loc_6b4881:
xor eax, eax
loc_6b4883:
cmp dword ptr [eax + 02Ch], 3
jle near ptr loc_6b4964
mov al, byte ptr [esi + 03BAh]
cmp al, 2
je short loc_6b48a7
cmp al, 4
je short loc_6b48a7
cmp al, 3
je short loc_6b48a7
cmp al, 5
jne near ptr loc_6b4964
loc_6b48a7:
push -1
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 4
fld dword ptr [eax]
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
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne near ptr loc_6b4964
mov ebx, dword ptr [esp + 0B8h]
mov edi, dword ptr [ebx]
or edi, 1
push -1
mov dword ptr [ebx], edi
call near ptr _Z15FindPlayerSpeedi
add esp, 4
mov ecx, eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_6b4923
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jnp short loc_6b495f
loc_6b4923:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_6b4930
lea edi, [esi + 4]
loc_6b4930:
lea ecx, [esp + 01Ch]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
push eax
lea edx, [esp + 034h]
push edi
push edx
call near ptr CVector__Sub
add esp, 014h
mov ecx, eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_6b4986
loc_6b495f:
or dword ptr [ebx], 2
jmp short loc_6b4986
loc_6b4964:
cmp word ptr [esi + 022h], 01B9h
jne short loc_6b497f
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 040h
je short loc_6b497f
mov eax, dword ptr [esp + 0B8h]
or dword ptr [eax], 1
loc_6b497f:
mov ebx, dword ptr [esp + 0B8h]
loc_6b4986:
test byte ptr [ebx], 1
jne near ptr loc_6b4a53
mov al, byte ptr ds:[unk_96914c]
test al, al
jne near ptr loc_6b4a53
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 018h
jne near ptr loc_6b4a32
mov eax, dword ptr [esi + 038Ch]
test eax, 010000h
je short loc_6b4a12
mov cl, byte ptr [esi + 03BAh]
test cl, cl
je short loc_6b49ea
mov ecx, dword ptr [ebp + 02Ch]
test ecx, ecx
je short loc_6b49ea
mov dl, byte ptr [ecx + 6]
test dl, dl
jle short loc_6b49ea
mov ecx, dword ptr [ecx + 010h]
fld dword ptr [ecx + 024h]
or eax, 8
fadd dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 0A8h]
jmp short loc_6b4a0c
loc_6b49ea:
mov edx, dword ptr [esi + 0384h]
add edx, 014h
mov edi, dword ptr [edx]
lea ecx, [esi + 0A4h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
and eax, 0FFFFFFF7h
loc_6b4a0c:
mov dword ptr [esi + 038Ch], eax
loc_6b4a12:
test byte ptr [esi + 038Ch], 4
je short loc_6b4a6b
mov eax, dword ptr [esi + 0384h]
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 01Ch]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr [eax + 01Ch]
jmp short loc_6b4a65
loc_6b4a32:
mov eax, dword ptr [esi + 0384h]
add eax, 014h
mov edx, dword ptr [eax]
lea ecx, [esi + 0A4h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
jmp short loc_6b4a6b
loc_6b4a53:
fld dword ptr [esi + 0878h]
fmul dword ptr ds:[unk_858c24]
fsub dword ptr [esi + 0898h]
loc_6b4a65:
fstp dword ptr [esi + 0ACh]
loc_6b4a6b:
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 4
je short loc_6b4a95
cmp al, 5
je short loc_6b4a95
test al, al
je short loc_6b4a95
cmp al, 8
je short loc_6b4a95
cmp al, 9
je short loc_6b4a95
test byte ptr [esi + 0428h], 1
je short loc_6b4a95
mov ecx, esi
call near ptr _ZN11CAutomobile13ScanForCrimesEv
loc_6b4a95:
mov al, byte ptr [esi + 042Ch]
test al, 8
je near ptr loc_6b4b95
test al, 4
jne near ptr loc_6b4b95
cmp byte ptr [esi + 04A4h], 2
je near ptr loc_6b4b95
cmp byte ptr [esi + 03BAh], 1
jne near ptr loc_6b4b95
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
add ecx, edx
test cl, 0Fh
jne near ptr loc_6b4b95
mov ax, word ptr [esi + 022h]
cmp ax, 01A4h
je near ptr loc_6b4b95
cmp ax, 01B6h
je near ptr loc_6b4b95
mov edi, dword ptr [esi + 014h]
test edi, edi
lea ebp, [edi + 030h]
jne short loc_6b4b00
lea ebp, [esi + 4]
loc_6b4b00:
push 040400000h
lea edx, [esp + 02Ch]
push edi
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
push 041200000h
add edi, 010h
lea eax, [esp + 048h]
push edi
push eax
call near ptr CVector__Scale_0
push eax
lea ecx, [esp + 048h]
push ebp
push ecx
call near ptr CVector__Add
add esp, 018h
push eax
lea edx, [esp + 024h]
push edx
call near ptr CVector__Add
push 0
push 0
push 0
push 0
push 0
push 1
push 1
push 1
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 0B8h]
push ecx
lea edx, [esp + 050h]
push edx
push ebp
mov dword ptr [esp + 04Ch], 0
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 03Ch
test al, al
je short loc_6b4b85
cmp dword ptr [esp + 010h], esi
jne short loc_6b4b95
lea eax, [esp + 01Ch]
push eax
jmp short loc_6b4b8a
loc_6b4b85:
lea ecx, [esp + 01Ch]
push ecx
loc_6b4b8a:
push esi
call near ptr sub_41d350
fstp st(0)
add esp, 8
loc_6b4b95:
mov dl, byte ptr [esi + 036h]
movzx eax, dl
shr eax, 3
xor bl, bl
cmp eax, 0Ch
db 0Fh,087h,05Dh,0Bh,00h,00h ; ja 0x6b5706
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6b5718]
dd offset loc_6b5718
loc_6b4bb0:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je short loc_6b4bf0
mov al, byte ptr ds:[_ZN8CVehicle24bDisableRemoteDetonationE]
test al, al
jne short loc_6b4bf0
mov edi, dword ptr [esi]
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call dword ptr [edi + 0A4h]
push 1
call near ptr _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb
add esp, 4
loc_6b4bf0:
cmp word ptr [esi + 022h], 01B9h
jne short loc_6b4c45
mov al, byte ptr ds:[_ZN8CVehicle33bDisableRemoteDetonationOnContactE]
test al, al
jne short loc_6b4c45
lea edx, [esp + 034h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
add esp, 8
mov ecx, esi
call near ptr _ZNK11CAutomobile22RcbanditCheckHitWheelsEv
test ax, ax
jne short loc_6b4c24
mov eax, dword ptr [esi + 040h]
test ah, 1
je short loc_6b4c45
loc_6b4c24:
push 1
call near ptr _ZN7CRemote33TakeRemoteControlledCarFromPlayerEb
mov edi, dword ptr [esi]
add esp, 4
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call dword ptr [edi + 0A4h]
loc_6b4c45:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
cmp dword ptr [eax + unk_b7ce48], esi
jne short loc_6b4c5e
mov bl, 1
jmp short loc_6b4c8d
loc_6b4c5e:
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_6b5706
mov eax, dword ptr [eax + 0530h]
cmp eax, 03Dh
je near ptr loc_6b5706
cmp eax, 03Ah
je near ptr loc_6b5706
cmp eax, 03Fh
je near ptr loc_6b5706
loc_6b4c8d:
mov ecx, dword ptr [esi + 0460h]
xor ebp, ebp
test ecx, ecx
je short loc_6b4ca0
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebp, eax
loc_6b4ca0:
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
test bl, bl
je short loc_6b4cba
push esi
call near ptr sub_563fd0
add esp, 4
test eax, eax
jl short loc_6b4cd7
jmp short loc_6b4ccf
loc_6b4cba:
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 0598h]
test eax, eax
je short loc_6b4ccf
cmp eax, 1
jne short loc_6b4cd7
loc_6b4ccf:
mov edx, dword ptr [esi]
mov ecx, esi
push eax
call dword ptr [edx + 060h]
loc_6b4cd7:
test byte ptr [esi + 036h], 0F8h
jne short loc_6b4d0d
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je short loc_6b4d0d
mov cx, word ptr [esi + 022h]
cmp cx, 021Bh
je short loc_6b4cf8
cmp eax, 4
je short loc_6b4d0d
loc_6b4cf8:
cmp cx, 0259h
je short loc_6b4d0d
cmp cx, 01B0h
je short loc_6b4d0d
mov ecx, esi
call near ptr _ZN8CVehicle18DoDriveByShootingsEv
loc_6b4d0d:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce98]
cmp ecx, 01F4h
jbe near ptr loc_6b4e05
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je near ptr loc_6b4e05
cmp eax, 4
je near ptr loc_6b4e05
lea eax, [ecx - 01F4h]
cmp eax, 03E8h
jb short loc_6b4d56
mov eax, 03E8h
loc_6b4d56:
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_6b4d68
fadd dword ptr ds:[unk_858c54]
loc_6b4d68:
fmul dword ptr ds:[unk_858f44]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858f0c]
fnstsw ax
test ah, 041h
jne short loc_6b4de1
test ebp, ebp
je short loc_6b4de1
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6b4da7
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 010h]
loc_6b4da7:
mov ecx, ebp
call near ptr _ZN4CPad20GetSteeringLeftRightEv
mov edx, dword ptr [esp + 014h]
movsx ecx, ax
mov eax, dword ptr [esi + 0384h]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr [edx + 014h]
fmul dword ptr ds:[unk_8d3138]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 01Ch]
fstp dword ptr [esi + 0ACh]
jmp short loc_6b4e14
loc_6b4de1:
fld dword ptr ds:[unk_8d3138]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [edx + 014h]
mov ecx, dword ptr [esi + 0384h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ecx + 01Ch]
fstp dword ptr [esi + 0ACh]
jmp short loc_6b4e14
loc_6b4e05:
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 01Ch]
mov dword ptr [esi + 0ACh], ecx
loc_6b4e14:
mov al, byte ptr [esi + 0960h]
test al, al
jne near ptr loc_6b51ae
test ebp, ebp
je near ptr loc_6b51ae
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je near ptr loc_6b51ae
cmp eax, 4
je near ptr loc_6b51ae
cmp eax, 1
mov edx, dword ptr ds:[unk_871034]
mov dword ptr [esp + 014h], edx
jne short loc_6b4e5c
mov eax, dword ptr ds:[unk_871038]
mov dword ptr [esp + 014h], eax
jmp short loc_6b4e6e
loc_6b4e5c:
push 0Eh
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 018h]
add esp, 4
fstp dword ptr [esp + 014h]
loc_6b4e6e:
fld dword ptr ds:[unk_859a94]
push ecx
fdiv dword ptr [esi + 090h]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
fmul dword ptr [esp + 01Ch]
add esp, 8
mov ecx, ebp
fmul dword ptr [esi + 090h]
fstp dword ptr [esp + 014h]
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
mov ecx, ebp
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
call near ptr _ZN4CPad17GetSteeringUpDownEv
movsx edx, ax
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
je near ptr loc_6b4f67
fld dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_6b4f67
fld dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_6b4f67
fld dword ptr ds:[unk_b73424]
push ecx
fmul dword ptr ds:[unk_871040]
fstp dword ptr [esp]
push 0BFC00000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03FC00000h
call near ptr _max
fstp dword ptr [esp + 020h]
fld dword ptr ds:[unk_b73428]
add esp, 4
fmul dword ptr ds:[unk_871040]
fstp dword ptr [esp]
push 0BFC00000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 03FC00000h
call near ptr _max
fstp dword ptr [esp + 018h]
add esp, 8
loc_6b4f67:
mov ecx, ebp
call near ptr _ZN4CPad12GetHandBrakeEv
test ax, ax
je near ptr loc_6b500f
mov ebx, dword ptr [esi + 014h]
lea eax, [ebx + 020h]
push eax
lea ecx, [esi + 050h]
push ecx
call near ptr dotProduct
fcom dword ptr ds:[unk_87103c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6b4fa8
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6b4fd6
loc_6b4fa8:
fld dword ptr ds:[unk_87103c]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6b50e0
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b50e0
jmp short loc_6b4fd8
loc_6b4fd6:
fstp st(0)
loc_6b4fd8:
lea edx, [ebx + 010h]
push edx
lea eax, [esi + 0A4h]
push eax
lea ecx, [esp + 048h]
push ecx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 024h]
add esp, 0Ch
push ebx
push ecx
fmul dword ptr [esp + 01Ch]
lea edx, [esp + 030h]
mov edi, eax
fstp dword ptr [esp]
push edx
jmp near ptr loc_6b50ad
loc_6b500f:
mov ecx, ebp
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
jne near ptr loc_6b50e0
mov ebx, dword ptr [esi + 014h]
lea ecx, [ebx + 010h]
push ecx
lea edx, [esi + 050h]
push edx
call near ptr dotProduct
fcom dword ptr ds:[unk_87103c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6b5050
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6b5076
loc_6b5050:
fld dword ptr ds:[unk_87103c]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6b50e0
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b50e0
jmp short loc_6b5078
loc_6b5076:
fstp st(0)
loc_6b5078:
lea eax, [ebx + 020h]
push eax
lea ecx, [esi + 0A4h]
push ecx
lea edx, [esp + 024h]
push edx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 024h]
add esp, 0Ch
push ebx
push ecx
fmul dword ptr [esp + 01Ch]
mov edi, eax
lea eax, [esp + 084h]
fstp dword ptr [esp]
push eax
loc_6b50ad:
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6b50e0:
mov ecx, ebp
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
jne near ptr loc_6b51ae
mov ebx, dword ptr [esi + 014h]
lea ecx, [esi + 050h]
push ebx
push ecx
call near ptr dotProduct
fcom dword ptr ds:[unk_87103c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6b511e
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6b5144
loc_6b511e:
fld dword ptr ds:[unk_87103c]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6b51ae
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b51ae
jmp short loc_6b5146
loc_6b5144:
fstp st(0)
loc_6b5146:
lea edx, [ebx + 010h]
push edx
lea eax, [esi + 0A4h]
push eax
lea ecx, [esp + 06Ch]
push ecx
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esp + 01Ch]
add esp, 0Ch
add ebx, 020h
push ebx
fmul dword ptr [esp + 018h]
push ecx
lea edx, [esp + 054h]
mov edi, eax
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6b51ae:
mov ecx, dword ptr [esp + 0B8h]
push ecx
mov ecx, esi
call near ptr sub_6a4af0
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b51cc:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
add esp, 4
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
push esi
call near ptr _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle
fld dword ptr [esi + 03C8h]
mov dl, byte ptr [esi + 0961h]
fmul dword ptr ds:[unk_858b38]
add esp, 4
lea eax, [esi + 04B4h]
push eax
push ecx
mov ecx, dword ptr [esi + 0384h]
fstp dword ptr [esp]
add ecx, 02Ch
mov byte ptr [esi + 0960h], 4
mov byte ptr [esi + 0962h], dl
mov byte ptr [esi + 0961h], 4
call near ptr _ZN13cTransmission25CalculateGearForSimpleCarEfRh
mov eax, dword ptr [esi + 014h]
push 03EB33333h
lea ecx, [esi + 044h]
push ecx
add eax, 010h
push eax
push 0
mov ecx, esi
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fld st(0)
fadd dword ptr [esi + 0828h]
mov ecx, esi
fstp dword ptr [esi + 0828h]
fld st(0)
fadd dword ptr [esi + 082Ch]
fstp dword ptr [esi + 082Ch]
fld st(0)
fadd dword ptr [esi + 0830h]
fstp dword ptr [esi + 0830h]
fadd dword ptr [esi + 0834h]
fstp dword ptr [esi + 0834h]
call near ptr sub_6a3820
mov eax, dword ptr [esi + 0514h]
test eax, eax
jbe short loc_6b528b
dec eax
mov dword ptr [esi + 0514h], eax
loc_6b528b:
and byte ptr [esi + 042Bh], 0DEh
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b52a1:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
push esi
call near ptr _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle
push esi
call near ptr sub_42fc40
add esp, 0Ch
mov ecx, esi
call near ptr sub_6a3820
test byte ptr [esi + 042Ah], 8
je short loc_6b52e8
mov al, byte ptr [esi + 0428h]
or al, 020h
mov dword ptr [esi + 049Ch], 0
mov dword ptr [esi + 04A0h], 03F800000h
mov byte ptr [esi + 0428h], al
loc_6b52e8:
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b5316
movzx edx, byte ptr [esi + 0747h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je near ptr loc_6b539c
loc_6b5316:
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b5340
movzx eax, byte ptr [esi + 0773h]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6b539c
loc_6b5340:
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b536a
movzx ecx, byte ptr [esi + 079Fh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je short loc_6b539c
loc_6b536a:
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6b5706
movzx edx, byte ptr [esi + 07CBh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_6b5706
loc_6b539c:
mov ax, word ptr [esi + 022h]
cmp ax, 01B9h
je near ptr loc_6b5706
cmp ax, 01EFh
je near ptr loc_6b5706
cmp ax, 01A8h
je near ptr loc_6b5706
mov al, byte ptr [esi + 0868h]
or al, 040h
mov byte ptr [esi + 0868h], al
fld dword ptr ds:[_ZN8CWeather8WetRoadsE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b5439
fld dword ptr ds:[fOne]
lea eax, [esi + 044h]
fsub dword ptr ds:[_ZN8CWeather8WetRoadsE]
push eax
push ecx
lea ecx, [esp + 060h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_87102c]
fchs
fstp dword ptr [esp]
push ecx
call near ptr CVector__Scale
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b5439:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
lea ecx, [esi + 044h]
fmul dword ptr [esi + 08Ch]
push ecx
push ecx
lea edx, [esp + 078h]
fmul dword ptr ds:[unk_87102c]
fchs
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b5487:
mov eax, dword ptr [esi + 08E8h]
xor edi, edi
cmp eax, edi
je short loc_6b549a
or byte ptr [esi + 042Ch], 2
loc_6b549a:
cmp dword ptr [esi + 08ECh], edi
je short loc_6b54a9
or byte ptr [esi + 042Ch], 2
loc_6b54a9:
cmp dword ptr [esi + 08F0h], edi
je short loc_6b54b8
or byte ptr [esi + 042Ch], 2
loc_6b54b8:
cmp dword ptr [esi + 08F4h], edi
je short loc_6b54c7
or byte ptr [esi + 042Ch], 2
loc_6b54c7:
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
mov ebx, 03F800000h
je short loc_6b5508
cmp eax, 4
jne short loc_6b550e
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
fcomp dword ptr ds:[unk_858b1c]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6b550e
loc_6b5508:
mov dword ptr [esi + 04A0h], ebx
loc_6b550e:
test byte ptr [esi + 042Ch], 2
je short loc_6b5523
mov dword ptr [esi + 04A0h], 03F000000h
jmp short loc_6b5561
loc_6b5523:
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
fcomp dword ptr ds:[unk_858c58]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6b555b
mov dword ptr [esi + 04A0h], 03E4CCCCDh
jmp short loc_6b5561
loc_6b555b:
mov dword ptr [esi + 04A0h], edi
loc_6b5561:
mov al, byte ptr [esi + 0428h]
mov cx, word ptr [esi + 045Ch]
and al, 0DFh
cmp cx, di
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 0494h], edi
mov dword ptr [esi + 049Ch], edi
je short loc_6b5596
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_6b5596
and dl, 0F8h
cmp dl, 028h
jne short loc_6b559c
loc_6b5596:
mov dword ptr [esi + 0514h], edi
loc_6b559c:
test byte ptr [esi + 042Ah], 8
je near ptr loc_6b5706
or al, 020h
mov byte ptr [esi + 0428h], al
mov dword ptr [esi + 049Ch], edi
mov dword ptr [esi + 04A0h], ebx
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b55cc:
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858c58]
xor edi, edi
fnstsw ax
test ah, 5
jnp near ptr loc_6b566a
mov ecx, dword ptr [esi + 0460h]
cmp ecx, edi
je short loc_6b565a
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b565a
mov eax, dword ptr [esi + 0460h]
cmp dword ptr [eax + 0530h], 03Fh
je short loc_6b566a
mov eax, dword ptr [eax + 047Ch]
push 0337h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6b566a
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0339h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6b566a
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0329h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_6b566a
loc_6b565a:
mov al, byte ptr [esi + 0428h]
mov dword ptr [esi + 04A0h], edi
and al, 0DFh
jmp short loc_6b5682
loc_6b566a:
mov al, byte ptr [esi + 0428h]
or al, 020h
mov dword ptr [esi + 04A0h], 03F800000h
mov dword ptr [esi + 049Ch], edi
loc_6b5682:
mov byte ptr [esi + 0428h], al
loc_6b5688:
mov ecx, esi
mov dword ptr [esi + 0494h], edi
mov dword ptr [esi + 049Ch], edi
call near ptr sub_4f4ce0
test al, al
jne short loc_6b5706
mov dword ptr [esi + 0514h], edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A4h
ret 4
loc_6b56b2:
mov dl, byte ptr [esi + 0428h]
or dl, 020h
mov dword ptr [esi + 04A0h], 03D4CCCCDh
mov byte ptr [esi + 0428h], dl
xor edi, edi
jmp short loc_6b5688
loc_6b56cf:
mov dl, byte ptr [esi + 0428h]
mov ecx, dword ptr [esi + 04C4h]
xor eax, eax
and dl, 0DFh
cmp ecx, eax
mov dword ptr [esi + 04A0h], eax
mov byte ptr [esi + 0428h], dl
mov dword ptr [esi + 0494h], eax
mov dword ptr [esi + 049Ch], eax
jne short loc_6b5706
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0F8h]
loc_6b5706:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0A4h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b5718:
dd offset loc_6b4c5e
dd offset loc_6b5706
dd offset loc_6b51cc
dd offset loc_6b52a1
dd offset loc_6b5487
dd offset loc_6b56b2
dd offset loc_6b5706
dd offset loc_6b5706
dd offset loc_6b4bb0
dd offset loc_6b55cc
dd offset loc_6b56cf
dd offset loc_6b5706
dd offset loc_6b52a1
nop
nop
nop
nop
.text ends
end
