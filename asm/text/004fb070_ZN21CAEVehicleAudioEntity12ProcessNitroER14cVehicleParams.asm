.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fZero:byte
extern unk_859a3c:byte
extern unk_8cc020:byte
extern unk_8cc028:byte
extern unk_8cc030:byte
extern unk_8cc038:byte
extern unk_8cc040:byte
extern unk_8cc044:byte
extern unk_b6bab0:byte
extern unk_b6bab4:byte
extern unk_b6bab8:byte
extern unk_b6babc:byte
public _ZN21CAEVehicleAudioEntity12ProcessNitroER14cVehicleParams
public loc_4fb0d2
public loc_4fb0fd
public loc_4fb12d
public loc_4fb14e
public loc_4fb1e5
public loc_4fb217
public loc_4fb23f
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity12ProcessNitroER14cVehicleParams:
push ecx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, ecx
mov ecx, dword ptr [edi + 010h]
test dword ptr [ecx + 038Ch], 080000h
je near ptr loc_4fb1e5
fld dword ptr [ecx + 08A4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4fb1e5
test byte ptr [ecx + 0428h], 010h
je near ptr loc_4fb1e5
test byte ptr [ecx + 042Bh], 040h
jne near ptr loc_4fb1e5
mov al, byte ptr [esi + 0244h]
test al, al
jne short loc_4fb0d2
push 0
push 066h
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_4fb0d2:
movsx eax, word ptr [edi + 020h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fld dword ptr [esi + 0248h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4fb0fd
fst dword ptr [esi + 0248h]
loc_4fb0fd:
fcom dword ptr [esi + 0248h]
fnstsw ax
test ah, 1
jne short loc_4fb12d
fld dword ptr ds:[unk_8cc040]
fadd dword ptr [esi + 0248h]
fstp dword ptr [esp + 010h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_4fb14e
fstp st(0)
fld dword ptr [esp + 010h]
jmp short loc_4fb14e
loc_4fb12d:
fld dword ptr [esi + 0248h]
fsub dword ptr ds:[unk_8cc044]
fstp dword ptr [esp + 010h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_4fb14e
fstp st(0)
fld dword ptr [esp + 010h]
loc_4fb14e:
fst dword ptr [esi + 0248h]
push 040400000h
fld dword ptr ds:[unk_b6babc]
sub esp, 8
fmul st(0), st(1)
mov ecx, esi
fadd dword ptr ds:[unk_8cc038]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_b6bab8]
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cc030]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b6bab0]
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cc020]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_b6bab4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cc028]
fstp dword ptr [esp]
push 0Ah
push 08Fh
fstp st(0)
push 5
push 7
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
push 040400000h
push ecx
push edx
push 01Ah
push 08Ah
push 013h
push 8
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop edi
mov byte ptr [esi + 0244h], 1
pop esi
pop ecx
ret 4
loc_4fb1e5:
mov al, byte ptr [esi + 0244h]
test al, al
je short loc_4fb23f
mov ecx, dword ptr [esi + 0120h]
test ecx, ecx
je short loc_4fb217
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0120h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0120h], 0
loc_4fb217:
mov ecx, dword ptr [esi + 0128h]
test ecx, ecx
je short loc_4fb23f
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0128h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0128h], 0
loc_4fb23f:
pop edi
mov byte ptr [esi + 0244h], 0
mov dword ptr [esi + 0248h], 0BF800000h
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
