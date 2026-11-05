.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern AudioEngine:byte
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_85eed4:byte
public _ZN20CAEWeaponAudioEntity15PlayGoggleSoundEsi
public loc_50359b
public loc_5035be
public loc_5035ce
public loc_503681
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity15PlayGoggleSoundEsi:
sub esp, 020h
mov eax, dword ptr [esp + 028h]
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
push edi
mov dword ptr [esp + 038h], edx
push 5
push 08Fh
fild dword ptr [esp + 040h]
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 020h], 0BF800000h
mov dword ptr [esp + 024h], 0
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 03F800000h
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_50359b
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_503681
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
mov dword ptr [esp + 8], 5
mov dword ptr [esp + 4], 08Fh
mov ecx, offset AEAudioHardware
jmp near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_50359b:
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_5035be
mov dword ptr [esp + 038h], 03F983809h
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_5035ce
loc_5035be:
mov dword ptr [esp + 038h], 03F800000h
mov dword ptr [esp + 010h], 03F983809h
loc_5035ce:
fld dword ptr [esp + 014h]
mov eax, dword ptr [esp + 038h]
fsub dword ptr ds:[unk_85eed4]
mov edx, dword ptr [esp + 018h]
push 0
mov ebp, dword ptr [esp + 038h]
push 0
fstp dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 01Ch]
push 0
push 0
push 03F800000h
push eax
mov eax, dword ptr [esp + 034h]
push 03F800000h
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
push esi
mov dword ptr [ecx + 4], eax
push ebp
lea edi, [esi + 8]
mov dword ptr [ecx + 8], edx
push 5
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov word ptr [esi + 05Eh], 01001h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 024h]
push 0
push 0
push 0
push 0
push 03F800000h
push eax
mov eax, dword ptr [esp + 040h]
push 03F800000h
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 058h]
push esi
mov dword ptr [ecx + 4], eax
push ebp
mov dword ptr [ecx + 8], edx
push 5
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov word ptr [esi + 05Eh], 01001h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503681:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
