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
extern g_blendDist_:byte
extern unk_858b44:byte
extern unk_862e18:byte
public _ZN20CAEWeaponAudioEntity22PlayFlameThrowerSoundsEP9CPhysicalssiff
public loc_5044b5
public loc_5044ed
public loc_5044f0
public loc_504551
public loc_50457e
public loc_504594
public loc_504597
public loc_504605
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity22PlayFlameThrowerSoundsEP9CPhysicalssiff:
push ebx
push ebp
push esi
push edi
push 5
mov esi, ecx
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_5044b5
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_504605
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 018h
loc_5044b5:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov ecx, dword ptr [esp + 018h]
cmp cx, -1
mov ebx, dword ptr [esp + 014h]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 020h]
je short loc_504551
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_5044ed
add eax, 030h
jmp short loc_5044f0
loc_5044ed:
lea eax, [ebx + 4]
loc_5044f0:
mov edx, dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858b44]
mov ebp, dword ptr [eax]
push 0
push 03CA3D70Ah
push 084h
push 0
push 03F800000h
push edx
push 03F28F5C3h
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push ecx
lea edi, [esi + 8]
mov dword ptr [edx + 4], ebp
push 5
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504551:
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_50457e
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 018h
loc_50457e:
mov ecx, dword ptr [esp + 01Ch]
cmp cx, -1
je short loc_504605
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_504594
add eax, 030h
jmp short loc_504597
loc_504594:
lea eax, [ebx + 4]
loc_504597:
fld dword ptr [esp + 028h]
mov ebp, dword ptr [eax]
fmul dword ptr ds:[unk_862e18]
push 0
push 0
push 084h
push 0
push 03F800000h
push ecx
fstp dword ptr [esp]
push 040000000h
fld dword ptr [esp + 03Ch]
sub esp, 010h
fsub dword ptr ds:[g_blendDist_]
mov edx, esp
lea edi, [esi + 8]
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push ecx
mov dword ptr [edx + 4], ebp
push 013h
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 2
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504605:
pop edi
pop esi
pop ebp
pop ebx
ret 018h
db 090h,090h,090h,090h
.text ends
end
