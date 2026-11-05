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
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public _ZN20CAEWeaponAudioEntity15PlayCameraSoundEP9CPhysicalif
public loc_504733
public loc_504761
public loc_504764
public loc_5047ba
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity15PlayCameraSoundEP9CPhysicalif:
push ebx
push esi
push edi
push 5
mov edi, ecx
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_504733
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_5047ba
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 0Ch
loc_504733:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
je short loc_504761
add eax, 030h
jmp short loc_504764
loc_504761:
lea eax, [ebx + 4]
loc_504764:
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 090h
push 0
push 03F800000h
push 03F800000h
push 03F28F5C3h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [edx + 4], ecx
push 02Dh
lea esi, [edi + 8]
push 5
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_5047ba:
pop edi
pop esi
pop ebx
ret 0Ch
.text ends
end
