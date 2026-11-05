.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType:near
extern _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZN8CVehicle33PossiblyDropFreeFallBombForPlayerE13eOrdnanceTypeb
public loc_6e07f9
public loc_6e07ff
public loc_6e081f
public loc_6e082c
public loc_6e0862
public loc_6e08f8
public loc_6e090a
public loc_6e0919
public loc_6e0932
public loc_6e093e
.text segment byte public use32 'CODE'
_ZN8CVehicle33PossiblyDropFreeFallBombForPlayerE13eOrdnanceTypeb:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 020h]
cmp ebx, 1
push esi
push edi
mov esi, ecx
jne short loc_6e07f9
mov edi, dword ptr [esi + 04FCh]
jmp short loc_6e07ff
loc_6e07f9:
mov edi, dword ptr [esi + 0500h]
loc_6e07ff:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_6e081f
push ebx
mov ecx, esi
call near ptr _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edi
cmp ecx, eax
jbe near ptr loc_6e093e
loc_6e081f:
mov edi, dword ptr [esi + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_6e082c
lea eax, [esi + 4]
loc_6e082c:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
push ebx
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType
fld dword ptr [esp + 018h]
mov cl, byte ptr [esi + 04A9h]
mov al, cl
shr al, 2
and al, 3
je short loc_6e0862
fchs
loc_6e0862:
fld dword ptr [esp + 0Ch]
test al, al
fadd st(0), st(1)
sete dl
push 0
shl dl, 2
fstp dword ptr [esp + 010h]
xor dl, cl
add edi, 010h
fstp st(0)
push edi
fld dword ptr [esp + 024h]
push 0
fadd dword ptr [esp + 01Ch]
and dl, 0Ch
xor dl, cl
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
sub esp, 0Ch
fld dword ptr [esp + 038h]
mov eax, esp
fadd dword ptr [esp + 02Ch]
mov dword ptr [eax], ecx
mov byte ptr [esi + 04A9h], dl
mov edx, dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
push 015h
push esi
mov dword ptr [eax + 8], ecx
call near ptr _ZN15CProjectileInfo13AddProjectileEP7CEntity11eWeaponType7CVectorfPS3_S1_
mov ecx, dword ptr [esi + 0460h]
add esp, 020h
test ecx, ecx
je short loc_6e0919
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6e0919
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 0598h]
test eax, eax
jne short loc_6e08f8
push eax
push 0A0h
push 0F0h
push eax
jmp short loc_6e090a
loc_6e08f8:
cmp eax, 1
jne short loc_6e0919
push 0
push 0A0h
push 0F0h
push eax
loc_6e090a:
call near ptr _ZN4CPad6GetPadEi
mov ecx, eax
add esp, 4
call near ptr _ZN4CPad10StartShakeEshj
loc_6e0919:
cmp ebx, 1
jne short loc_6e0932
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 04FCh], eax
pop edi
pop esi
pop ebx
add esp, 018h
ret 8
loc_6e0932:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0500h], ecx
loc_6e093e:
pop edi
pop esi
pop ebx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
