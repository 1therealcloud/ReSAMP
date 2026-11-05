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
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public _ZN20CAEWeaponAudioEntity21PlayMiniGunFireSoundsEP9CPhysicali
public loc_504818
public loc_504872
public loc_50489b
public loc_50489e
public loc_5048fc
public loc_504912
public loc_50493b
public loc_504945
public loc_504948
public loc_504954
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity21PlayMiniGunFireSoundsEP9CPhysicali:
mov eax, dword ptr [esp + 8]
cmp eax, 096h
push ebx
push esi
push edi
mov esi, ecx
je near ptr loc_504912
cmp eax, 091h
je near ptr loc_504912
cmp eax, 095h
jne short loc_504818
mov al, byte ptr [esi + 07Dh]
test al, al
mov bl, 1
jne near ptr loc_504945
mov eax, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push 098h
push 0Dh
push 0Ch
push 0Bh
push 010h
push 0Fh
push eax
jmp near ptr loc_50493b
loc_504818:
cmp eax, 097h
jne near ptr loc_504948
mov al, byte ptr [esi + 07Ch]
test al, al
jne near ptr loc_5048fc
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_504872
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_504954
pop edi
pop esi
pop ebx
mov dword ptr [esp + 8], 5
mov dword ptr [esp + 4], 08Fh
mov ecx, offset AEAudioHardware
jmp near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_504872:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 097h]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
je short loc_50489b
add eax, 030h
jmp short loc_50489e
loc_50489b:
lea eax, [ebx + 4]
loc_50489e:
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 084h
push 0
push 0
push 03F800000h
push 03F28F5C3h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 0Eh
lea edi, [esi + 8]
push 5
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 5
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov byte ptr [esi + 07Ch], 1
loc_5048fc:
mov byte ptr [esi + 07Fh], 0
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 090h], edx
pop edi
pop esi
pop ebx
ret 8
loc_504912:
mov al, byte ptr [esi + 07Dh]
test al, al
mov bl, 1
jne short loc_504945
mov ecx, dword ptr [esp + 010h]
push 03F800000h
push 03F800000h
push 0
push 096h
push 0Dh
push 0Ch
push 0Bh
push 010h
push 0Fh
push ecx
loc_50493b:
mov ecx, esi
call near ptr _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
mov byte ptr [esi + 07Dh], bl
loc_504945:
mov byte ptr [esi + 07Fh], bl
loc_504948:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 090h], edx
loc_504954:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
