.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aFire:byte
extern aFire_bike:byte
extern aFire_car:byte
extern aFire_large:byte
extern aFire_med:byte
extern aFlame:byte
extern aHeli_dust:byte
extern aMolotov_flame:byte
extern aSmoke_flare:byte
extern aTeargas:byte
extern aWater_fnt_tme:byte
extern aWater_fountain:byte
extern aWater_hydrant:byte
public _ZN10FxSystem_c9DoFxAudioE7CVector
public loc_4aad68
public loc_4aad82
public loc_4aad9c
public loc_4aadba
public loc_4aadd8
public loc_4aadf6
public loc_4aae14
public loc_4aae32
public loc_4aae50
public loc_4aae6e
public loc_4aae8c
public loc_4aaeaa
public loc_4aaec8
.text segment byte public use32 'CODE'
_ZN10FxSystem_c9DoFxAudioE7CVector:
sub esp, 028h
push ebx
push ebp
push esi
push edi
push offset aFire
mov esi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aFire_med
mov edi, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aFire_large
mov ebx, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aFire_car
mov ebp, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aFire_bike
mov dword ptr [esp + 024h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aFlame
mov dword ptr [esp + 02Ch], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aMolotov_flame
mov dword ptr [esp + 034h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aWater_hydrant
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aWater_fountain
mov dword ptr [esp + 044h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aWater_fnt_tme
mov dword ptr [esp + 04Ch], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aSmoke_flare
mov dword ptr [esp + 054h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aTeargas
mov dword ptr [esp + 05Ch], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push offset aHeli_dust
mov dword ptr [esp + 064h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esp + 068h], eax
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 8]
add esp, 034h
cmp ecx, edi
jne short loc_4aad68
lea ecx, [esp + 03Ch]
push ecx
push 082h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aad68:
mov edx, dword ptr [esi + 8]
cmp dword ptr [edx + 8], ebx
jne short loc_4aad82
lea eax, [esp + 03Ch]
push eax
push 083h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aad82:
mov ecx, dword ptr [esi + 8]
cmp dword ptr [ecx + 8], ebp
jne short loc_4aad9c
lea edx, [esp + 03Ch]
push edx
push 084h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aad9c:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 010h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aadba
lea edx, [esp + 03Ch]
push edx
push 085h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aadba:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 014h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aadd8
lea edx, [esp + 03Ch]
push edx
push 086h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aadd8:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 018h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aadf6
lea edx, [esp + 03Ch]
push edx
push 087h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aadf6:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 01Ch]
cmp dword ptr [eax + 8], ecx
jne short loc_4aae14
lea edx, [esp + 03Ch]
push edx
push 088h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aae14:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aae32
lea edx, [esp + 03Ch]
push edx
push 089h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aae32:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 024h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aae50
lea edx, [esp + 03Ch]
push edx
push 089h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aae50:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 028h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aae6e
lea edx, [esp + 03Ch]
push edx
push 089h
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aae6e:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 02Ch]
cmp dword ptr [eax + 8], ecx
jne short loc_4aae8c
lea edx, [esp + 03Ch]
push edx
push 08Ah
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aae8c:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 030h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aaeaa
lea edx, [esp + 03Ch]
push edx
push 08Bh
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aaeaa:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 034h]
cmp dword ptr [eax + 8], ecx
jne short loc_4aaec8
lea edx, [esp + 03Ch]
push edx
push 08Ch
lea ecx, [esi + 07Ch]
call near ptr _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
loc_4aaec8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
