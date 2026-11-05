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
extern g_blendDist_:byte
extern sub_4ef5d0:near
public sub_4e2790
public loc_4e27ed
public loc_4e281b
public loc_4e281e
public loc_4e2887
public loc_4e2893
.text segment byte public use32 'CODE'
sub_4e2790:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 094h]
push edi
push eax
push esi
push ebx
mov ecx, offset AESoundManager
call near ptr sub_4ef5d0
test ax, ax
jne near ptr loc_4e2887
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e27ed
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_4e2893
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 4
loc_4e27ed:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + ebx*1]
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 010h]
je short loc_4e281b
lea eax, [ecx + 030h]
jmp short loc_4e281e
loc_4e281b:
add eax, 4
loc_4e281e:
mov ecx, dword ptr [esp + 010h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 3
lea edi, [esi + 8]
push 2
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esi + 094h]
push ecx
mov ecx, edi
mov dword ptr [esi + 024h], 03F400000h
mov word ptr [esi + 05Eh], 084h
mov dword ptr [esi + 014h], ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e2887:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 080h], edx
loc_4e2893:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
