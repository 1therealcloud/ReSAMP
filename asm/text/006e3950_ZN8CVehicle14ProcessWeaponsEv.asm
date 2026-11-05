.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN14CWeaponEffects25ClearCrossHairImmediatelyEi:near
extern _ZN8CVehicle13FirePlaneGunsEv:near
extern _ZN8CVehicle15GetPlaneNumGunsEv:near
extern _ZN8CVehicle17SelectPlaneWeaponEb13eOrdnanceType:near
extern _ZN8CVehicle19FireUnguidedMissileE13eOrdnanceTypeb:near
extern _ZN8CVehicle22FireHeatSeakingMissileEP7CEntity13eOrdnanceTypeb:near
extern _ZN8CVehicle26GetPlaneWeaponFiringStatusERbR13eOrdnanceType:near
extern _ZN8CVehicle33PossiblyDropFreeFallBombForPlayerE13eOrdnanceTypeb:near
public _ZN8CVehicle14ProcessWeaponsEv
public loc_6e3986
public loc_6e39d7
public loc_6e39fd
public loc_6e3a11
public loc_6e3a1e
public loc_6e3a2e
public loc_6e3a5a
public loc_6e3a68
public loc_6e3a79
public loc_6e3a87
public loc_6e3a9a
public loc_6e3aa5
public loc_6e3ab8
public loc_6e3ace
public loc_6e3ad0
public loc_6e3ad6
public loc_6e3adb
public loc_6e3add
public loc_6e3ae4
.text segment byte public use32 'CODE'
_ZN8CVehicle14ProcessWeaponsEv:
sub esp, 8
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0594h]
xor ebx, ebx
cmp eax, 4
jne short loc_6e3986
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_6e3986
mov eax, dword ptr [esi + 09DCh]
test eax, eax
jne short loc_6e3986
push ebx
call near ptr _ZN14CWeaponEffects25ClearCrossHairImmediatelyEi
add esp, 4
loc_6e3986:
test dword ptr [esi + 040h], 020000000h
db 0Fh,085h,04Ah,01h,00h,00h ; jne 0x6e3add
mov al, byte ptr [esi + 036h]
push ebp
push edi
xor cl, cl
xor edi, edi
shr al, 3
test al, al
mov byte ptr [esp + 010h], cl
mov dword ptr [esp + 014h], edi
je short loc_6e39d7
cmp al, 8
je short loc_6e39d7
test byte ptr [esi + 042Ch], 010h
je short loc_6e39fd
cmp word ptr [esi + 022h], 0208h
mov cl, 1
mov edi, 1
jne short loc_6e39fd
cmp byte ptr [esi + 0513h], 3
jne short loc_6e39fd
mov edi, 2
jmp short loc_6e39fd
loc_6e39d7:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle26GetPlaneWeaponFiringStatusERbR13eOrdnanceType
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push edi
push edx
mov ecx, esi
mov ebx, eax
call near ptr _ZN8CVehicle17SelectPlaneWeaponEb13eOrdnanceType
mov cl, dl
loc_6e39fd:
movzx eax, byte ptr [esi + 0513h]
dec eax
cmp eax, 3
db 077h,07Dh ; ja 0x6e3a87
db 0FFh,024h,085h,0E4h,03Ah,06Eh,00h ; jmp dword ptr [eax*4 + 0x6e3ae4]
loc_6e3a11:
test cl, cl
je short loc_6e3a87
mov ecx, esi
call near ptr _ZN8CVehicle13FirePlaneGunsEv
jmp short loc_6e3a87
loc_6e3a1e:
test edi, edi
je short loc_6e3a87
push 1
push edi
mov ecx, esi
call near ptr _ZN8CVehicle33PossiblyDropFreeFallBombForPlayerE13eOrdnanceTypeb
jmp short loc_6e3a87
loc_6e3a2e:
test edi, edi
je short loc_6e3a87
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
je short loc_6e3a68
cmp al, 8
je short loc_6e3a68
mov al, byte ptr [esi + 03BAh]
cmp al, 023h
je short loc_6e3a5a
cmp al, 03Bh
je short loc_6e3a5a
cmp al, 03Fh
je short loc_6e3a5a
mov ebx, dword ptr [esi + 041Ch]
jmp short loc_6e3a68
loc_6e3a5a:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ebx, eax
loc_6e3a68:
test ebx, ebx
je short loc_6e3a87
push 1
push edi
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle22FireHeatSeakingMissileEP7CEntity13eOrdnanceTypeb
jmp short loc_6e3a87
loc_6e3a79:
test edi, edi
je short loc_6e3a87
push 1
push edi
mov ecx, esi
call near ptr _ZN8CVehicle19FireUnguidedMissileE13eOrdnanceTypeb
loc_6e3a87:
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
jne short loc_6e3a9a
mov ebx, dword ptr [esi + 0A0Ch]
jmp short loc_6e3aa5
loc_6e3a9a:
cmp eax, 4
jne short loc_6e3adb
mov ebx, dword ptr [esi + 09D4h]
loc_6e3aa5:
test ebx, ebx
je short loc_6e3adb
mov ecx, esi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
mov ebp, eax
xor edi, edi
test ebp, ebp
jle short loc_6e3adb
loc_6e3ab8:
mov ecx, dword ptr [ebx + edi*4]
test ecx, ecx
je short loc_6e3ad6
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6e3ace
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_6e3ad0
loc_6e3ace:
xor eax, eax
loc_6e3ad0:
push eax
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
loc_6e3ad6:
inc edi
cmp edi, ebp
jl short loc_6e3ab8
loc_6e3adb:
pop edi
pop ebp
loc_6e3add:
pop esi
pop ebx
add esp, 8
ret
db 090h
loc_6e3ae4:
dd offset loc_6e3a11
db 01Eh,03Ah,06Eh,00h,02Eh,03Ah,06Eh,00h,079h,03Ah,06Eh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
