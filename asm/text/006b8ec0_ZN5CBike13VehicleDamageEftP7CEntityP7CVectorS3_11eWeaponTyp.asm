.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_:near
extern _ZN6CStats21GetPercentageProgressEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern dotProduct:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858cc8:byte
extern unk_858fe8:byte
extern unk_859ef8:byte
extern unk_859f80:byte
extern unk_85f0a0:byte
extern unk_85f0fc:byte
extern unk_862d68:byte
public _ZN5CBike13VehicleDamageEftP7CEntityP7CVectorS3_11eWeaponType
public loc_6b8f2d
public loc_6b8f52
public loc_6b8fac
public loc_6b8fed
public loc_6b90b2
public loc_6b9126
public loc_6b914a
public loc_6b917a
public loc_6b9182
public loc_6b91ac
public loc_6b91b8
public loc_6b91c2
public loc_6b91fc
public loc_6b9243
public loc_6b9244
.text segment byte public use32 'CODE'
_ZN5CBike13VehicleDamageEftP7CEntityP7CVectorS3_11eWeaponType:
push ecx
fld dword ptr [esp + 8]
push esi
fcomp qword ptr ds:[unk_859ef8]
mov esi, ecx
fnstsw ax
test ah, 041h
je near ptr loc_6b9244
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_6b9244
test byte ptr [esi + 042Ah], 020h
je near ptr loc_6b9244
mov eax, dword ptr [esi + 0D8h]
mov dword ptr [esp + 0Ch], eax
test byte ptr [esi + 036h], 0F8h
jne short loc_6b8f2d
call near ptr _ZN6CStats21GetPercentageProgressEv
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 1
jne short loc_6b8f2d
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
loc_6b8f2d:
mov cl, byte ptr [esi + 0614h]
test cl, 010h
je short loc_6b8f52
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_6b8f52
and cl, 0EFh
mov byte ptr [esi + 0614h], cl
loc_6b8f52:
mov edx, dword ptr [esi + 0DCh]
push edi
xor eax, eax
mov ax, word ptr [esi + 0F8h]
lea edi, [esi + 0E0h]
push edi
lea ecx, [esi + 0ECh]
push ecx
mov ecx, dword ptr [esi + 0D8h]
push edx
push eax
push ecx
push esi
call near ptr _ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_
mov ecx, dword ptr [esi + 0DCh]
add esp, 018h
test ecx, ecx
je short loc_6b8fac
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 2
jne short loc_6b8fac
lea eax, [esi + 050Ch]
push eax
mov byte ptr [esi + 0508h], 031h
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6b8fac:
test dword ptr [esi + 040h], 0100000h
jne near ptr loc_6b9243
mov eax, dword ptr [esi + 0DCh]
test eax, eax
je short loc_6b8fed
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 1
jne short loc_6b8fed
mov ecx, dword ptr [esi + 014h]
add ecx, 020h
push ecx
push edi
call near ptr dotProduct
fcomp dword ptr ds:[unk_858cc8]
add esp, 8
fnstsw ax
test ah, 041h
je near ptr loc_6b9243
loc_6b8fed:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 041h
jne near ptr loc_6b91fc
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 028h
je near ptr loc_6b91fc
test byte ptr [esi + 0428h], 1
je near ptr loc_6b90b2
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_6b90b2
mov edi, dword ptr [esi + 0DCh]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6b90b2
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 020h
je short loc_6b90b2
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
lea ecx, [esi + 044h]
mov edi, eax
call near ptr CVector__Magnitude
fstp dword ptr [esp + 8]
lea ecx, [edi + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_6b90b2
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
lea ecx, [eax + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6b90b2
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_6b90b2:
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 0384h]
fsub dword ptr ds:[unk_858fe8]
fmul dword ptr [ecx + 0C8h]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6b91fc
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_6b914a
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6b914a
mov edi, dword ptr [esi + 0DCh]
test edi, edi
je short loc_6b914a
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 2
jne short loc_6b914a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne short loc_6b9126
cmp byte ptr [edi + 04A4h], 2
je short loc_6b914a
loc_6b9126:
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_6b914a
mov ecx, dword ptr [esi + 0460h]
push 0
push 0
push 0
push 03F800000h
push 0
push 042h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6b914a:
mov eax, dword ptr [esi + 04C0h]
push 0
push -1
mov dword ptr [esp + 010h], eax
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
mov al, byte ptr [esi + 0429h]
jne short loc_6b9182
test al, al
fld dword ptr [esp + 010h]
js short loc_6b917a
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6b91c2
loc_6b917a:
fmul dword ptr ds:[unk_85f0a0]
jmp short loc_6b91c2
loc_6b9182:
test al, al
js short loc_6b91b8
mov edi, dword ptr [esi + 0DCh]
test edi, edi
je short loc_6b91ac
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6b91ac
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_862d68]
jmp short loc_6b91c2
loc_6b91ac:
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c84]
jmp short loc_6b91c2
loc_6b91b8:
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_85f0fc]
loc_6b91c2:
fsubr dword ptr [esi + 04C0h]
fstp dword ptr [esi + 04C0h]
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_6b91fc
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6b91fc
mov dword ptr [esi + 04C0h], 03F800000h
loc_6b91fc:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_6b9243
mov al, byte ptr [esi + 0614h]
test al, 040h
jne short loc_6b9243
mov ecx, dword ptr [esi + 0DCh]
or al, 040h
test ecx, ecx
mov byte ptr [esi + 0614h], al
lea eax, [esi + 0800h]
mov dword ptr [esi + 07BCh], 0
mov dword ptr [eax], ecx
je short loc_6b9243
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6b9243:
pop edi
loc_6b9244:
pop esi
pop ecx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
