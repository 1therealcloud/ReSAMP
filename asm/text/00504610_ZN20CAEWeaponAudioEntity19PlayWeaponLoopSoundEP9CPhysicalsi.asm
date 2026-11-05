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
public _ZN20CAEWeaponAudioEntity19PlayWeaponLoopSoundEP9CPhysicalsiffi
public loc_504653
public loc_504681
public loc_504684
public loc_5046e4
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity19PlayWeaponLoopSoundEP9CPhysicalsiffi:
push ebx
push esi
push edi
push 5
mov edi, ecx
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_504653
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_5046e4
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 018h
loc_504653:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 018h]
je short loc_504681
add eax, 030h
jmp short loc_504684
loc_504681:
lea eax, [ebx + 4]
loc_504684:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 018h]
push 0
push 0
push 0A4h
push 0
push 03F800000h
push ecx
push 03F800000h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 040h]
push edi
push ecx
lea esi, [edi + 8]
push 5
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov edx, dword ptr [esp + 024h]
push esi
mov ecx, offset AESoundManager
mov dword ptr [edi + 014h], edx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_5046e4:
pop edi
pop esi
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h
.text ends
end
