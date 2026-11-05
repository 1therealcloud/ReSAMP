.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff:near
extern _ZN20CAEWeaponAudioEntity15PlayCameraSoundEP9CPhysicalif:near
extern _ZN20CAEWeaponAudioEntity15PlayGoggleSoundEsi:near
extern _ZN20CAEWeaponAudioEntity19PlayWeaponLoopSoundEP9CPhysicalsiffi:near
extern _ZN20CAEWeaponAudioEntity21PlayMiniGunFireSoundsEP9CPhysicali:near
extern _ZN20CAEWeaponAudioEntity22PlayFlameThrowerSoundsEP9CPhysicalssiff:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali
public loc_504fa6
public loc_504fcd
public loc_504ff4
public loc_50501e
public loc_505045
public loc_50506c
public loc_505093
public loc_5050ba
public loc_5050e1
public loc_505108
public loc_50511b
public loc_50512c
public loc_505142
public loc_505167
public loc_505176
public loc_50519b
public loc_5051ab
public loc_5051d0
public loc_5051e0
public loc_5051f6
public loc_505220
public loc_505231
public loc_50523f
public weaponSoundss
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity10WeaponFireE11eWeaponTypeP9CPhysicali:
mov eax, dword ptr [esp + 8]
test eax, eax
push esi
mov esi, ecx
db 0Fh,084h,0B0h,02h,00h,00h ; je 0x50523f
mov ecx, dword ptr [esp + 8]
add ecx, -016h
cmp ecx, 017h
db 0Fh,087h,0A0h,02h,00h,00h ; ja 0x50523f
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x505244]
dd offset weaponSoundss
loc_504fa6:
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03FB504D5h
push 0
push ecx
push 8
push 7
push 6
push 035h
push 034h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_504fcd:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03F71A177h
push 0
push edx
push 8
push 7
push 6
push 035h
push 034h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_504ff4:
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0C0E00000h
push ecx
push -1
push 018h
push 018h
push 04Dh
push 04Ch
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_50501e:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push edx
push 5
push 4
push 3
push 035h
push 021h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_505045:
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push ecx
push 2
push 1
push 0
push 01Eh
push 01Dh
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_50506c:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03FA1450Fh
push 0
push edx
push 2
push 1
push 0
push 01Eh
push 01Dh
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_505093:
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push ecx
push 2
push 012h
push 011h
push 01Eh
push 01Dh
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_5050ba:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push edx
push 017h
push 01Bh
push 01Ah
push 035h
push 034h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_5050e1:
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03F63D70Ah
push 0
push ecx
push 017h
push 01Bh
push 01Ah
push 035h
push 034h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_505108:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push edx
jmp short loc_50512c
loc_50511b:
mov ecx, dword ptr [esp + 010h]
push 03F6E147Bh
push 03F4B2FECh
push 0
push ecx
loc_50512c:
push 017h
push 016h
push 015h
push 04Ah
push 049h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_505142:
mov ecx, dword ptr [esi + 084h]
test ecx, ecx
jne short loc_505167
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 0C1600000h
push edx
push 01Ah
push 053h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity22PlayFlameThrowerSoundsEP9CPhysicalssiff
loc_505167:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 084h], eax
pop esi
ret 0Ch
loc_505176:
mov ecx, dword ptr [esi + 088h]
test ecx, ecx
jne short loc_50519b
mov ecx, dword ptr [esp + 010h]
push 3
push 03F800000h
push 0C1A00000h
push ecx
push 01Ch
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity19PlayWeaponLoopSoundEP9CPhysicalsiffi
loc_50519b:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 088h], edx
pop esi
ret 0Ch
loc_5051ab:
mov ecx, dword ptr [esi + 08Ch]
test ecx, ecx
jne short loc_5051d0
mov ecx, dword ptr [esp + 010h]
push 4
push 03F4B2FECh
push 0C1A00000h
push ecx
push 9
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity19PlayWeaponLoopSoundEP9CPhysicalsiffi
loc_5051d0:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 08Ch], edx
pop esi
ret 0Ch
loc_5051e0:
mov ecx, dword ptr [esp + 010h]
push 0C1600000h
push ecx
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity15PlayCameraSoundEP9CPhysicalif
pop esi
ret 0Ch
loc_5051f6:
mov edx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0C1600000h
push edx
push -1
push -1
push -1
push -1
push 031h
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
pop esi
ret 0Ch
loc_505220:
mov ecx, dword ptr [esp + 010h]
push ecx
push eax
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity21PlayMiniGunFireSoundsEP9CPhysicali
pop esi
ret 0Ch
loc_505231:
mov edx, dword ptr [esp + 010h]
push edx
push 040h
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity15PlayGoggleSoundEsi
loc_50523f:
pop esi
ret 0Ch
nop
weaponSoundss:
dd offset loc_504fa6
dd offset loc_504ff4
dd offset loc_504fcd
dd offset loc_505108
dd offset loc_50511b
dd offset loc_505108
dd offset loc_505045
dd offset loc_505093
dd offset loc_50501e
dd offset loc_50501e
dd offset loc_50506c
dd offset loc_5050e1
dd offset loc_5050ba
dd offset loc_50523f
dd offset loc_50523f
dd offset loc_505142
dd offset loc_505220
dd offset loc_50523f
dd offset loc_5051f6
dd offset loc_505176
dd offset loc_5051ab
dd offset loc_5051e0
dd offset loc_505231
dd offset loc_505231
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
