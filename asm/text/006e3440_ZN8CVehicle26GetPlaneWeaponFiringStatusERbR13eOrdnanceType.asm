.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale_0:near
extern _ZN14CWeaponEffects10IsLockedOnEi:near
extern _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:near
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPad14TargetJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld32FindPlayerSlotWithVehiclePointerEP7CEntity:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CVehicle24bDisableRemoteDetonationE:byte
extern _ZN8CVehicle38ScanAndMarkTargetForHeatSeekingMissileEP7CEntity:near
extern _vectorOpPlus:near
extern unk_c8a83c:byte
extern unk_c8a84c:byte
extern unk_c8a84d:byte
extern unk_c8a84e:byte
extern unk_c8a85c:byte
public _ZN8CVehicle26GetPlaneWeaponFiringStatusERbR13eOrdnanceType
public loc_6e347c
public loc_6e3490
public loc_6e34a6
public loc_6e34c6
public loc_6e34ed
public loc_6e3534
public loc_6e35ef
public loc_6e3679
public loc_6e368b
public loc_6e36b2
public loc_6e36d3
public loc_6e36ed
public loc_6e36f3
public loc_6e3738
public loc_6e3768
public loc_6e3780
public loc_6e3794
public loc_6e37bd
public loc_6e37d3
public loc_6e37f0
public loc_6e3804
.text segment byte public use32 'CODE'
_ZN8CVehicle26GetPlaneWeaponFiringStatusERbR13eOrdnanceType:
sub esp, 030h
push ebx
push ebp
push esi
mov esi, ecx
push edi
push esi
call near ptr _ZN6CWorld32FindPlayerSlotWithVehiclePointerEP7CEntity
push eax
call near ptr _ZN4CPad6GetPadEi
mov ebp, eax
movsx eax, word ptr [esi + 022h]
add eax, 0FFFFFE57h
add esp, 8
cmp eax, 097h
db 0Fh,087h,065h,03h,00h,00h ; ja 0x6e37d3
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6e3804]
dd offset loc_6e3804
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6e37f0]
dd offset loc_6e37f0
loc_6e347c:
mov ecx, ebp
call near ptr _ZN4CPad14GetCarGunFiredEv
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_6e3490
mov ecx, dword ptr [esp + 044h]
mov byte ptr [ecx], 1
loc_6e3490:
mov edx, dword ptr [esp + 048h]
mov dword ptr [edx], 0
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e34a6:
mov ecx, ebp
call near ptr _ZN4CPad14GetCarGunFiredEv
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_6e34c6
mov eax, dword ptr [esp + 044h]
mov byte ptr [eax], 1
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e34c6:
mov ecx, ebp
call near ptr _ZN4CPad14CarGunJustDownEv
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_6e37d3
mov ecx, dword ptr [esp + 048h]
mov dword ptr [ecx], 1
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e34ed:
mov edi, dword ptr [esp + 048h]
mov dword ptr [edi], 0
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, ebp
call near ptr _ZN4CPad14CarGunJustDownEv
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_6e35ef
mov ecx, dword ptr [esi + 04D4h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
cmp eax, ecx
jbe near ptr loc_6e35ef
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_6e3534
lea eax, [esi + 4]
loc_6e3534:
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 8]
push 0C0200000h
lea eax, [edi + 010h]
mov dword ptr [esp + 018h], ecx
push eax
lea ecx, [esp + 030h]
push ecx
mov dword ptr [esp + 024h], edx
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 8]
push 0BF800000h
lea eax, [edi + 020h]
mov dword ptr [esp + 030h], ecx
push eax
lea ecx, [esp + 048h]
push ecx
mov dword ptr [esp + 03Ch], edx
call near ptr CVector__Scale_0
add esp, 018h
push eax
lea ecx, [esp + 020h]
call near ptr _vectorOpPlus
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
push 0
add edi, 010h
push edi
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
push 0
fadd dword ptr [esp + 020h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 03Ch]
mov dword ptr [edx + 4], ecx
fadd dword ptr [esp + 030h]
push 03Ah
push esi
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 8], eax
call near ptr _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esp + 068h]
add esp, 020h
mov dword ptr [esi + 04D4h], ecx
loc_6e35ef:
mov ecx, ebp
call near ptr _ZN4CPad14CarGunJustDownEv
db 066h,03Dh,02h,00h ; cmp ax, 2
jne near ptr loc_6e368b
push 0
call near ptr _ZN14CWeaponEffects10IsLockedOnEi
add esp, 4
test al, al
je short loc_6e3679
mov eax, dword ptr [esi + 09DCh]
test eax, eax
je short loc_6e3679
mov edx, dword ptr [esi + 09E0h]
push edx
mov ecx, esi
call near ptr _ZN8CVehicle38ScanAndMarkTargetForHeatSeekingMissileEP7CEntity
test eax, eax
je short loc_6e3679
cmp eax, dword ptr [esi + 09E0h]
jne short loc_6e3679
sub ebx, dword ptr [esi + 09DCh]
cmp ebx, 05DCh
jbe short loc_6e3679
mov dword ptr [edi], 2
mov byte ptr ds:[unk_c8a84c], 0FFh
mov byte ptr ds:[unk_c8a84d], 0
mov byte ptr ds:[unk_c8a84e], 0
mov dword ptr ds:[unk_c8a85c], 03F800000h
mov dword ptr ds:[unk_c8a83c], 0
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e3679:
mov dword ptr [edi], 1
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e368b:
mov ecx, ebp
call near ptr _ZN4CPad14TargetJustDownEv
test al, al
je short loc_6e36b2
mov dword ptr [esi + 09DCh], ebx
mov dword ptr [esi + 09E0h], 0
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e36b2:
mov ecx, ebp
call near ptr _ZN4CPad9GetTargetEv
test al, al
je near ptr loc_6e3768
mov eax, dword ptr [esi + 09DCh]
xor edi, edi
cmp eax, edi
jne short loc_6e36d3
mov dword ptr [esi + 09DCh], ebx
loc_6e36d3:
mov eax, dword ptr [esi + 09E0h]
push eax
mov ecx, esi
call near ptr _ZN8CVehicle38ScanAndMarkTargetForHeatSeekingMissileEP7CEntity
cmp eax, edi
je short loc_6e36ed
cmp eax, dword ptr [esi + 09E0h]
je short loc_6e36f3
loc_6e36ed:
mov dword ptr [esi + 09DCh], ebx
loc_6e36f3:
sub ebx, dword ptr [esi + 09DCh]
cmp ebx, 05DCh
mov dword ptr ds:[unk_c8a83c], edi
jbe short loc_6e3738
mov byte ptr ds:[unk_c8a84c], 0FFh
mov byte ptr ds:[unk_c8a84d], 0
mov byte ptr ds:[unk_c8a84e], 0
mov dword ptr ds:[unk_c8a85c], 03F800000h
mov dword ptr [esi + 09E0h], eax
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e3738:
mov cl, 0FFh
mov byte ptr ds:[unk_c8a84c], cl
mov byte ptr ds:[unk_c8a84d], cl
mov byte ptr ds:[unk_c8a84e], cl
mov dword ptr ds:[unk_c8a85c], 0
mov dword ptr [esi + 09E0h], eax
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e3768:
xor eax, eax
mov dword ptr [esi + 09DCh], eax
mov dword ptr [esi + 09E0h], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e3780:
mov ecx, ebp
call near ptr _ZN4CPad14GetCarGunFiredEv
db 066h,03Dh,02h,00h ; cmp ax, 2
mov edi, dword ptr [esp + 044h]
jne short loc_6e3794
mov byte ptr [edi], 1
loc_6e3794:
cmp word ptr [esi + 022h], 01D0h
jne short loc_6e37bd
mov al, byte ptr ds:[_ZN8CVehicle24bDisableRemoteDetonationE]
test al, al
je short loc_6e37bd
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je short loc_6e37bd
mov ecx, ebp
call near ptr _ZN4CPad14GetCarGunFiredEv
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_6e37bd
mov byte ptr [edi], al
loc_6e37bd:
mov ecx, dword ptr [esp + 048h]
mov dword ptr [ecx], 0
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 8
loc_6e37d3:
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 048h]
pop edi
pop esi
mov byte ptr [edx], 0
pop ebp
mov dword ptr [eax], 0
xor eax, eax
pop ebx
add esp, 030h
ret 8
loc_6e37f0:
dd offset loc_6e34a6
dd offset loc_6e3780
dd offset loc_6e347c
dd offset loc_6e34ed
dd offset loc_6e37d3
loc_6e3804:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,01h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,00h,090h,090h,090h,090h
.text ends
end
