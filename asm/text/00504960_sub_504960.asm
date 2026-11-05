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
extern unk_859bb4:byte
extern unk_85ba50:byte
public sub_504960
public loc_50498d
public loc_5049d8
public loc_504a14
public loc_504a18
public loc_504a24
public loc_504a27
public loc_504a89
public loc_504a8d
.text segment byte public use32 'CODE'
sub_504960:
sub esp, 8
push ebp
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 010h], 03F800000h
mov dword ptr [esp + 0Ch], 03F800000h
jne short loc_50498d
mov byte ptr [edi + 07Fh], 3
pop edi
pop esi
pop ebp
add esp, 8
ret 4
loc_50498d:
cmp byte ptr [edi + 07Fh], 2
je near ptr loc_504a89
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_5049d8
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_504a8d
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
add esp, 8
ret 4
loc_5049d8:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 09Dh]
mov dl, byte ptr [ebp + 036h]
mov dword ptr [esp + 018h], ecx
and dl, 7
cmp dl, 2
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jne short loc_504a14
cmp dword ptr [ebp + 0594h], 4
jne short loc_504a14
fld dword ptr ds:[unk_859bb4]
mov dword ptr [esp + 0Ch], 03F4B2FECh
jmp short loc_504a18
loc_504a14:
fld dword ptr [esp + 010h]
loc_504a18:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_504a24
add eax, 030h
jmp short loc_504a27
loc_504a24:
lea eax, [ebp + 4]
loc_504a27:
mov ecx, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85ba50]
mov edx, dword ptr [esp + 018h]
push 0
push 0
push 084h
push 0
push 03F800000h
push ecx
push ecx
fstp dword ptr [esp]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 03Fh
lea esi, [edi + 8]
mov dword ptr [ecx + 8], eax
push 5
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
mov dword ptr [edi + 014h], 8
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504a89:
mov byte ptr [edi + 07Fh], 2
loc_504a8d:
pop edi
pop esi
pop ebp
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
