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
extern unk_859000:byte
extern unk_8595f0:byte
extern unk_8ae5ac:byte
public _ZN26CAEGlobalWeaponAudioEntity14ProjectileFireE11eWeaponTypeP9CPhysicali
public loc_4df0ed
public loc_4df0fd
public loc_4df100
public loc_4df195
public loc_4df1a1
public loc_4df1a4
public loc_4df206
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntity14ProjectileFireE11eWeaponTypeP9CPhysicali:
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov eax, dword ptr [esp + 014h]
cmp eax, 013h
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
jl near ptr loc_4df206
cmp eax, 014h
jg near ptr loc_4df206
movsx eax, byte ptr [edi + 0A4h]
inc eax
cdq
mov ecx, 3
idiv ecx
push 5
push 08Fh
mov ecx, offset AEAudioHardware
mov bl, dl
mov byte ptr [edi + 0A4h], bl
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4df0ed
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_4df206
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_4df0ed:
mov ebp, dword ptr [esp + 018h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4df0fd
add eax, 030h
jmp short loc_4df100
loc_4df0fd:
lea eax, [ebp + 4]
loc_4df100:
fld dword ptr [esp + 01Ch]
push 0
fsub dword ptr ds:[unk_859000]
push 03CA3D70Ah
push 080h
push 0
push 03F800000h
movsx ebx, bl
mov edx, dword ptr [ebx*4 + unk_8ae5ac]
push edx
mov edx, dword ptr [eax]
push 040400000h
sub esp, 010h
mov ecx, esp
lea esi, [edi + 8]
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 044h
mov dword ptr [ecx + 8], eax
push 5
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4df195
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_4df195:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4df1a1
add eax, 030h
jmp short loc_4df1a4
loc_4df1a1:
lea eax, [ebp + 4]
loc_4df1a4:
fld dword ptr [ebx*4 + unk_8ae5ac]
push 0
fmul dword ptr ds:[unk_8595f0]
push 03CA3D70Ah
push 080h
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 034h]
fstp dword ptr [esp]
push 040400000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [edx + 4], ecx
push 01Ah
push 013h
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4df206:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h
.text ends
end
