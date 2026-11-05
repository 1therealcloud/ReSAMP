.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN6CStats21GetPercentageProgressEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon21FireInstantHitFromCarEP8CVehiclebb:near
extern sub_743d70:near
extern unk_858628:byte
extern unk_969178:byte
public _ZN7CWeapon11FireFromCarEP8CVehiclebb
public loc_73fa2f
public loc_73fa36
public loc_73fa3c
public loc_73fa75
public loc_73fa89
public loc_73faaf
public loc_73fab2
public loc_73faf4
public loc_73fb01
.text segment byte public use32 'CODE'
_ZN7CWeapon11FireFromCarEP8CVehiclebb:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_73fa2f
cmp eax, 1
jne short loc_73fa36
loc_73fa2f:
mov eax, dword ptr [esi + 8]
test eax, eax
jg short loc_73fa3c
loc_73fa36:
xor al, al
pop esi
ret 0Ch
loc_73fa3c:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
push ecx
push edi
mov ecx, esi
call near ptr _ZN7CWeapon21FireInstantHitFromCarEP8CVehiclebb
test al, al
je near ptr loc_73fb01
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_73fa75
push 091h
lea ecx, [eax + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_73fa75:
mov al, byte ptr ds:[unk_969178]
test al, al
jne short loc_73fab2
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_73fa89
dec eax
mov dword ptr [esi + 8], eax
loc_73fa89:
mov eax, dword ptr [esi + 0Ch]
cmp eax, 061A8h
jge short loc_73fab2
test eax, eax
jle short loc_73fab2
test byte ptr [edi + 036h], 0F8h
jne short loc_73faaf
call near ptr _ZN6CStats21GetPercentageProgressEv
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_73fab2
loc_73faaf:
dec dword ptr [esi + 0Ch]
loc_73fab2:
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi + 4], 1
jne short loc_73faf4
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_73fb01
mov edx, dword ptr [esi]
push 1
mov dword ptr [esi + 4], 2
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
add esp, 8
mov ecx, eax
call near ptr sub_743d70
add eax, edi
mov dword ptr [esi + 010h], eax
pop edi
mov al, 1
pop esi
ret 0Ch
loc_73faf4:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 03E8h
mov dword ptr [esi + 010h], eax
loc_73fb01:
pop edi
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
