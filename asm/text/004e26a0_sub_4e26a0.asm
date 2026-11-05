.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public sub_4e26a0
public loc_4e26d1
public loc_4e26f9
public loc_4e270f
public loc_4e2712
.text segment byte public use32 'CODE'
sub_4e26a0:
push ebx
push esi
push edi
push 020h
mov esi, ecx
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e26d1
push 020h
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 4
loc_4e26d1:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov cx, word ptr [esi + 07Eh]
mov dword ptr [esp + 010h], edx
inc cx
cmp cx, 4
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jle short loc_4e26f9
xor ecx, ecx
loc_4e26f9:
mov eax, dword ptr [esi + 094h]
mov word ptr [esi + 07Eh], cx
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_4e270f
lea eax, [edx + 030h]
jmp short loc_4e2712
loc_4e270f:
add eax, 4
loc_4e2712:
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push ecx
lea edi, [esi + 8]
mov dword ptr [edx + 4], ebx
push 020h
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push 1
push 080h
mov ecx, edi
mov dword ptr [esi + 028h], 03D70D845h
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 094h]
push ecx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
