.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh:near
extern _ZN14CWeaponEffects25ClearCrossHairImmediatelyEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_:near
public _ZN8CVehicle38ScanAndMarkTargetForHeatSeekingMissileEP7CEntity
public loc_6e0413
public loc_6e047b
public loc_6e047d
public loc_6e04ca
public loc_6e04d6
public loc_6e04d9
public loc_6e053c
public loc_6e054b
public loc_6e0551
public loc_6e0564
public loc_6e057a
public loc_6e057d
.text segment byte public use32 'CODE'
_ZN8CVehicle38ScanAndMarkTargetForHeatSeekingMissileEP7CEntity:
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
push edi
lea eax, [ecx + 030h]
jne short loc_6e0413
lea eax, [esi + 4]
loc_6e0413:
mov edx, dword ptr [esp + 014h]
push edx
push 1
push esi
add ecx, 010h
mov edi, dword ptr [ecx]
push 03F99999Ah
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN7CWeapon31PickTargetForHeatSeekingMissileE7CVectorS0_fP7CEntitybS2_
mov edi, eax
mov eax, dword ptr [esi + 0594h]
add esp, 028h
xor ebp, ebp
cmp eax, 4
jne short loc_6e047b
mov ecx, dword ptr [esi + 09E4h]
and ecx, 07FFFFFFFh
cmp ecx, 1
sbb eax, eax
mov ebp, esi
neg eax
jmp short loc_6e047d
loc_6e047b:
xor eax, eax
loc_6e047d:
test edi, edi
je near ptr loc_6e053c
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, eax
cmp edx, 03E8h
jbe near ptr loc_6e053c
mov al, byte ptr [edi + 01Ch]
mov ecx, dword ptr [esi + 01Ch]
mov bl, byte ptr [esi + 01Ch]
and al, 1
mov byte ptr [esp + 014h], al
mov eax, 0FFFFFFFEh
and ecx, eax
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [edi + 01Ch]
and edx, eax
mov eax, dword ptr [edi + 014h]
and bl, 1
test eax, eax
mov dword ptr [edi + 01Ch], edx
lea ecx, [eax + 030h]
jne short loc_6e04ca
lea ecx, [edi + 4]
loc_6e04ca:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6e04d6
add eax, 030h
jmp short loc_6e04d9
loc_6e04d6:
lea eax, [esi + 4]
loc_6e04d9:
push 0
push 1
push 0
push 1
push 0
push 1
push 1
push ecx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
mov ecx, dword ptr [esi + 01Ch]
xor ebx, ecx
and ebx, 1
xor ecx, ebx
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [edi + 01Ch]
xor ecx, ecx
mov cl, byte ptr [esp + 038h]
add esp, 024h
xor ecx, edx
and ecx, 1
xor edx, ecx
test ebp, ebp
mov dword ptr [edi + 01Ch], edx
je short loc_6e054b
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, 1
cmp ecx, edx
sbb edx, edx
movzx ecx, al
neg edx
and edx, 07FFFFFFFh
shl ecx, 01Fh
or edx, ecx
mov dword ptr [ebp + 09E4h], edx
jmp short loc_6e054b
loc_6e053c:
test ebp, ebp
je short loc_6e0564
mov eax, dword ptr [ebp + 09E4h]
shr eax, 01Fh
and al, 1
loc_6e054b:
test al, al
jne short loc_6e0564
xor edi, edi
loc_6e0551:
push 0
call near ptr _ZN14CWeaponEffects25ClearCrossHairImmediatelyEi
add esp, 4
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_6e0564:
test edi, edi
je short loc_6e0551
test byte ptr [esi + 036h], 0F8h
jne short loc_6e0551
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6e057a
add eax, 030h
jmp short loc_6e057d
loc_6e057a:
lea eax, [edi + 4]
loc_6e057d:
mov ecx, dword ptr [eax]
push 1
push 03FA66666h
push 064h
push 0FFh
push 0FFh
push 0FFh
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh
add esp, 028h
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
