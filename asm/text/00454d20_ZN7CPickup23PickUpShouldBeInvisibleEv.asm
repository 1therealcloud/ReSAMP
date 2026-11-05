.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPickup__GetPickupCoords:near
extern CVector__Sub:near
extern MI_PICKUP_KILLFRENZY:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN13CLocalisation10GermanGameEv:near
extern _ZN13CLocalisation10KillFrenzyEv:near
extern _ZN7CDarkel13FrenzyOnGoingEv:near
extern _ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType:near
extern _ZN8CPickups14WeaponForModelEi:near
extern _miKillfrenzy2plyr:byte
extern unk_85862c:byte
extern unk_859b04:byte
extern unk_859b08:byte
extern unk_b6f065:byte
public _ZN7CPickup23PickUpShouldBeInvisibleEv
public loc_454d67
public loc_454d7f
public loc_454e34
public loc_454e4b
public loc_454e6b
public loc_454e72
.text segment byte public use32 'CODE'
_ZN7CPickup23PickUpShouldBeInvisibleEv:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
sub esp, 024h
test al, al
push esi
mov esi, ecx
jne near ptr loc_454e6b
mov ax, word ptr [esi + 018h]
cmp ax, word ptr ds:[MI_PICKUP_KILLFRENZY]
jne short loc_454d67
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne near ptr loc_454e6b
call near ptr _ZN7CDarkel13FrenzyOnGoingEv
test al, al
jne near ptr loc_454e6b
call near ptr _ZN13CLocalisation10KillFrenzyEv
test al, al
je near ptr loc_454e6b
loc_454d67:
cmp byte ptr [esi + 01Ch], 015h
jne short loc_454d7f
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
jne near ptr loc_454e6b
loc_454d7f:
mov cx, word ptr [esi + 018h]
cmp cx, word ptr ds:[_miKillfrenzy2plyr]
jne near ptr loc_454e34
call near ptr _ZN13CLocalisation10GermanGameEv
test al, al
je near ptr loc_454e34
lea edx, [esp + 4]
push edx
mov ecx, esi
call near ptr CPickup__GetPickupCoords
fld dword ptr [eax]
fsub dword ptr ds:[unk_859b08]
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_859b04]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jnp near ptr loc_454e6b
lea eax, [esp + 4]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
mov dword ptr [esp + 0Ch], 0451CF000h
mov dword ptr [esp + 010h], 044970000h
mov dword ptr [esp + 014h], 0
call near ptr CPickup__GetPickupCoords
push eax
lea edx, [esp + 024h]
push edx
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jnp short loc_454e6b
loc_454e34:
mov al, byte ptr ds:[unk_b6f065]
test al, al
je short loc_454e4b
cmp byte ptr [esi + 01Ch], 010h
je short loc_454e4b
cmp word ptr [esi + 018h], 016Eh
jne short loc_454e6b
loc_454e4b:
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je short loc_454e72
movzx eax, word ptr [esi + 018h]
push eax
call near ptr _ZN8CPickups14WeaponForModelEi
push eax
call near ptr _ZN7CWeapon19CanBeUsedFor2PlayerE11eWeaponType
add esp, 8
test al, al
jne short loc_454e72
loc_454e6b:
mov al, 1
pop esi
add esp, 024h
ret
loc_454e72:
xor al, al
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
