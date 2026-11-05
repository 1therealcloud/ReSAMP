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
extern unk_858c54:byte
public sub_4da190
public loc_4da1d1
public loc_4da29b
public loc_4da2a9
.text segment byte public use32 'CODE'
sub_4da190:
push ecx
push ebx
push ebp
push esi
push edi
push 2
mov esi, ecx
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4da1d1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_4da2a9
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 010h
loc_4da1d1:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 076h]
mov ebp, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push 0
push 0
push 4
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 02Ch]
push 0
fild dword ptr [esp + 020h]
push 03F800000h
push 03FA147AEh
push 040200000h
fadd dword ptr [esp + 040h]
lea edi, [esi + 8]
fstp dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 040h]
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
push esi
mov dword ptr [edx + 4], eax
push 043h
mov dword ptr [edx + 8], ecx
push 2
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 1
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [esp + 01Ch]
push 0
mov ecx, dword ptr [esp + 024h]
push 0
push 4
push 0
push 03F800000h
push 0
push 040200000h
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
push esi
mov dword ptr [edx + 4], eax
push 042h
mov dword ptr [edx + 8], ecx
push 2
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esi + 014h], 2
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0A6h
test edx, edx
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
jge short loc_4da29b
fadd dword ptr ds:[unk_858c54]
loc_4da29b:
fstp dword ptr [esi + 018h]
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4da2a9:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
