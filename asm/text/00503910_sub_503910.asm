.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern sub_4ef520:near
extern sub_4efc60:near
public sub_503910
public loc_503946
public loc_503963
public loc_5039a8
public loc_5039c0
public loc_5039d6
public loc_5039f8
public loc_5039fb
public loc_503a55
public loc_503a6e
public loc_503a80
public loc_503aa2
public loc_503aa5
public loc_503aff
public loc_503b12
.text segment byte public use32 'CODE'
sub_503910:
push ebx
push esi
push edi
push 028h
mov esi, ecx
push 024h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_503963
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4ef520
test ax, ax
je short loc_503946
push 0
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_503946:
pop edi
pop esi
pop ebx
mov dword ptr [esp + 8], 028h
mov dword ptr [esp + 4], 024h
mov ecx, offset AEAudioHardware
jmp near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_503963:
mov eax, dword ptr [esp + 014h]
sub eax, 099h
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1 + 099h]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
je near ptr loc_503a6e
dec eax
je short loc_5039c0
dec eax
jne near ptr loc_503b12
mov al, byte ptr [esi + 080h]
cmp al, 1
je short loc_5039a8
cmp al, 2
jne near ptr loc_503b12
loc_5039a8:
mov byte ptr [esi + 080h], 2
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 094h], eax
pop edi
pop esi
pop ebx
ret 8
loc_5039c0:
mov al, byte ptr [esi + 080h]
cmp al, 3
je short loc_5039d6
test al, al
je short loc_5039d6
cmp al, 1
jne near ptr loc_503b12
loc_5039d6:
push esi
push 0Ah
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_503a55
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_5039f8
add eax, 030h
jmp short loc_5039fb
loc_5039f8:
lea eax, [ebx + 4]
loc_5039fb:
mov ecx, dword ptr [esp + 014h]
push 0
push 0
push 084h
push 0
push 0
push 03F800000h
push 03FA00000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 0
lea edi, [esi + 8]
push 028h
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 0Ah
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503a55:
mov byte ptr [esi + 080h], 1
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 094h], ecx
pop edi
pop esi
pop ebx
ret 8
loc_503a6e:
mov al, byte ptr [esi + 080h]
cmp al, 4
je short loc_503a80
test al, al
jne near ptr loc_503b12
loc_503a80:
push esi
push 9
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_503aff
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_503aa2
add eax, 030h
jmp short loc_503aa5
loc_503aa2:
lea eax, [ebx + 4]
loc_503aa5:
mov edx, dword ptr [esp + 014h]
push 0
push 0
push 084h
push 0
push 0
push 03F800000h
push 03F28F5C3h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push 1
lea edi, [esi + 8]
mov dword ptr [ecx + 8], eax
push 028h
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 9
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503aff:
mov byte ptr [esi + 080h], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 094h], ecx
loc_503b12:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
