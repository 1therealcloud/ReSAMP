.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern unk_859f80:byte
extern unk_862d20:byte
extern unk_862d24:byte
extern unk_862d28:byte
extern unk_8cbc44:byte
extern unk_8cbc48:byte
extern unk_8cbff8:byte
extern unk_8cc000:byte
extern unk_8cc008:byte
extern unk_8cc00c:byte
extern unk_8cc014:byte
extern unk_8cc01c:byte
extern unk_b6baa0:byte
extern unk_b6baa4:byte
extern unk_b6baa8:byte
extern unk_b6baac:byte
public _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams
public loc_4fae46
public loc_4fae5f
public loc_4fae76
public loc_4fae8d
public loc_4fae8f
public loc_4fae91
public loc_4faea1
public loc_4faead
public loc_4faee8
public loc_4faef0
public loc_4faf00
public loc_4faf28
public loc_4faf92
public loc_4fafbc
public loc_4fafda
public loc_4fafe3
public loc_4fb033
public loc_4fb05b
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, ecx
mov ecx, dword ptr [ebp + 010h]
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_4fae46
mov cl, 1
mov bl, cl
jmp short loc_4fae91
loc_4fae46:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d28]
fnstsw ax
test ah, 5
jp short loc_4fae5f
mov cl, 1
mov bl, cl
jmp short loc_4fae91
loc_4fae5f:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d24]
fnstsw ax
test ah, 5
jp short loc_4fae76
mov cl, 1
jmp short loc_4fae8f
loc_4fae76:
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[unk_862d20]
fnstsw ax
test ah, 5
jp short loc_4fae8d
mov cl, 1
jmp short loc_4fae8f
loc_4fae8d:
xor cl, cl
loc_4fae8f:
xor bl, bl
loc_4fae91:
mov eax, dword ptr [esi + 4]
test byte ptr [eax + 042Bh], 040h
je short loc_4faea1
xor cl, cl
mov bl, 1
loc_4faea1:
mov al, byte ptr [esi + 080h]
test al, al
je short loc_4faead
xor bl, bl
loc_4faead:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4faee8
fld dword ptr [ebp + 01Ch]
fdiv dword ptr [eax + 058h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp near ptr loc_4fafbc
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_4fafbc
fstp st(0)
loc_4faee8:
mov dword ptr [esp + 014h], 0
loc_4faef0:
mov al, byte ptr [esi + 0A8h]
test al, al
je near ptr loc_4fafe3
xor bl, bl
loc_4faf00:
mov ecx, dword ptr [esi + 0130h]
test ecx, ecx
je short loc_4faf28
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0130h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0130h], 0
loc_4faf28:
test bl, bl
je near ptr loc_4fb033
mov edx, dword ptr [ebp + 010h]
test byte ptr [edx + 0428h], 010h
je near ptr loc_4fb033
fld dword ptr ds:[unk_b6baa8]
mov eax, dword ptr [esi + 4]
fmul dword ptr [esp + 014h]
mov cl, byte ptr [eax + 042Bh]
test cl, 040h
fadd dword ptr ds:[unk_8cc00c]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_b6baac]
fmul dword ptr [esp + 014h]
fadd dword ptr ds:[unk_8cc014]
fstp dword ptr [esp + 014h]
je short loc_4faf92
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_8cbc44]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_8cbc48]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_4faf92:
mov ecx, dword ptr ds:[unk_8cc01c]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 014h]
push ecx
push edx
push eax
push 2
push 08Ah
push 013h
push 0Ah
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_4fafbc:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4fafda
fstp st(0)
mov dword ptr [esp + 014h], 03F800000h
jmp near ptr loc_4faef0
loc_4fafda:
fstp dword ptr [esp + 014h]
jmp near ptr loc_4faef0
loc_4fafe3:
test cl, cl
je near ptr loc_4faf00
fld dword ptr ds:[unk_b6baa0]
mov ecx, dword ptr ds:[unk_8cc008]
fmul dword ptr [esp + 014h]
push ecx
sub esp, 8
mov ecx, esi
fadd dword ptr ds:[unk_8cbff8]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_b6baa4]
fmul dword ptr [esp + 020h]
fadd dword ptr ds:[unk_8cc000]
fstp dword ptr [esp]
push 01Ch
push 08Fh
push 5
push 9
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
jmp near ptr loc_4faf28
loc_4fb033:
mov ecx, dword ptr [esi + 0138h]
test ecx, ecx
je short loc_4fb05b
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0138h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0138h], 0
loc_4fb05b:
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
