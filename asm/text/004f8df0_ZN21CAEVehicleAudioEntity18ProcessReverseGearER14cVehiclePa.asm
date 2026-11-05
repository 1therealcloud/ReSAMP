.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN21CAEVehicleAudioEntity16PlayReverseSoundEsff:near
extern fZero:byte
extern g_blendDist_:byte
extern unk_858ee8:byte
extern unk_859ef8:byte
extern unk_8cbd24:byte
extern unk_8cbd28:byte
extern unk_8cbd2c:byte
public _ZN21CAEVehicleAudioEntity18ProcessReverseGearER14cVehicleParams
public loc_4f8e40
public loc_4f8e55
public loc_4f8e71
public loc_4f8e77
public loc_4f8e8e
public loc_4f8eae
public loc_4f8eea
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity18ProcessReverseGearER14cVehicleParams:
sub esp, 8
mov edx, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edx + 010h]
mov al, byte ptr [ecx + 0428h]
or esi, 0FFFFFFFFh
test al, 010h
mov dword ptr [esp + 8], 0C2C80000h
mov dword ptr [esp + 0Ch], 03F800000h
je near ptr loc_4f8eea
fld dword ptr [ecx + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4f8e40
mov al, byte ptr [ecx + 04B4h]
test al, al
jne near ptr loc_4f8eea
loc_4f8e40:
mov al, byte ptr [ecx + 0961h]
test al, al
jbe short loc_4f8e55
mov eax, dword ptr [edx + 014h]
fld dword ptr [edx + 01Ch]
fdiv dword ptr [eax + 060h]
jmp short loc_4f8e77
loc_4f8e55:
mov al, byte ptr [ecx + 0962h]
test al, al
jbe short loc_4f8e71
fld dword ptr [ecx + 0964h]
fmul dword ptr ds:[unk_858ee8]
fstp dword ptr [ecx + 0964h]
loc_4f8e71:
fld dword ptr [ecx + 0964h]
loc_4f8e77:
fcom dword ptr ds:[fZero]
fst dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4f8e8e
fchs
fst dword ptr [esp + 014h]
loc_4f8e8e:
mov ecx, dword ptr [edx + 010h]
fld dword ptr [ecx + 049Ch]
mov esi, 013h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4f8eae
mov esi, 014h
loc_4f8eae:
fld dword ptr ds:[unk_8cbd28]
fmul st(0), st(1)
fadd dword ptr ds:[unk_8cbd24]
fstp dword ptr [esp + 0Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_4f8eea
mov edx, dword ptr [esp + 014h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr ds:[unk_8cbd2c]
fstp dword ptr [esp + 8]
loc_4f8eea:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push esi
mov ecx, edi
call near ptr _ZN21CAEVehicleAudioEntity16PlayReverseSoundEsff
pop edi
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
