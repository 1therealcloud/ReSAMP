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
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern unk_858b44:byte
extern unk_858c54:byte
public sub_503b20
public loc_503b6e
public loc_503b98
public loc_503b9b
public loc_503c09
public loc_503c4f
public loc_503c5b
public loc_503c5e
public loc_503cc0
public loc_503cce
.text segment byte public use32 'CODE'
sub_503b20:
cmp dword ptr [esp + 4], 4
push ebx
push esi
push edi
mov edi, ecx
jne near ptr loc_503cce
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_503b6e
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_503cce
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 0Ch
loc_503b6e:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov ebx, dword ptr [esp + 014h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
je short loc_503b98
add eax, 030h
jmp short loc_503b9b
loc_503b98:
lea eax, [ebx + 4]
loc_503b9b:
fld dword ptr [esp + 010h]
mov edx, dword ptr [eax]
fsub dword ptr ds:[unk_858b44]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 03F800000h
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 051h
lea esi, [edi + 8]
mov dword ptr [ecx + 8], eax
push 5
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov dword ptr [edi + 014h], 0Dh
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ecx, ecx
jge short loc_503c09
fadd dword ptr ds:[unk_858c54]
loc_503c09:
fstp dword ptr [edi + 018h]
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_503c4f
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_503cce
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 0Ch
loc_503c4f:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_503c5b
add eax, 030h
jmp short loc_503c5e
loc_503c5b:
lea eax, [ebx + 4]
loc_503c5e:
mov edx, dword ptr [esp + 010h]
push 0
push 0
push 084h
push 0
push 03F800000h
push 0
push 03F800000h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 02Fh
mov dword ptr [ecx + 8], eax
push 2
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov dword ptr [edi + 014h], 0Eh
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test ecx, ecx
jge short loc_503cc0
fadd dword ptr ds:[unk_858c54]
loc_503cc0:
fstp dword ptr [edi + 018h]
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503cce:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
