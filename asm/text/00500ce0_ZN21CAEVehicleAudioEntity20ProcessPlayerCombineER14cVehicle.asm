.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_8cbf84:byte
extern unk_8cbf88:byte
public _ZN21CAEVehicleAudioEntity20ProcessPlayerCombineER14cVehicleParams
public loc_500d46
public loc_500d4e
public loc_500d8d
public loc_500db5
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity20ProcessPlayerCombineER14cVehicleParams:
push esi
push 028h
mov esi, ecx
push 045h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_500db5
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 010h]
test byte ptr [ecx + 0428h], 010h
je near ptr loc_500d8d
fld dword ptr [eax + 01Ch]
fdiv dword ptr ds:[unk_8cbf88]
fstp dword ptr [esp + 8]
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_500d46
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_500d4e
mov dword ptr [esp + 8], 0
jmp short loc_500d4e
loc_500d46:
mov dword ptr [esp + 8], 03F800000h
loc_500d4e:
mov edx, dword ptr [esp + 8]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
push 040000000h
fadd dword ptr ds:[unk_8cbf84]
mov ecx, esi
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
push eax
push 03F800000h
push 3
push 045h
push 028h
push 0Bh
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop esi
ret 4
loc_500d8d:
mov ecx, dword ptr [esi + 0140h]
test ecx, ecx
je short loc_500db5
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0140h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0140h], 0
loc_500db5:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
