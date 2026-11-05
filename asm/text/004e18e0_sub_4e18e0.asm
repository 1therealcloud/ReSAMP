.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _CSurfaceData__isAudWater:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern fZero:byte
extern g_surfaceInfos:byte
public sub_4e18e0
public loc_4e195a
public loc_4e198d
public loc_4e19af
public loc_4e19c0
public loc_4e19d2
public loc_4e19d5
public loc_4e1a31
.text segment byte public use32 'CODE'
sub_4e18e0:
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 094h]
mov ecx, dword ptr [eax + 046Ch]
xor ebp, ebp
test ch, 2
jne near ptr loc_4e1a31
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + esi*1]
movzx eax, byte ptr [eax + 0BAh]
mov dword ptr [esp + 014h], edx
push eax
mov ecx, offset g_surfaceInfos
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
call near ptr _CSurfaceData__isAudWater
test al, al
mov ecx, offset AEAudioHardware
je short loc_4e198d
push 020h
push 080h
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e195a
push 020h
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_4e195a:
push 4
push 0
mov ebx, 020h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
mov ecx, eax
add esp, 8
mov ebp, 032h
fnstsw ax
test ah, 041h
je short loc_4e19c0
mov dword ptr [esp + 014h], 0
jmp short loc_4e19c0
loc_4e198d:
push 029h
push 0
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e19af
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_4e19af:
xor ecx, ecx
cmp esi, 03Ah
setne cl
mov ebx, 029h
dec ecx
and ecx, 6
loc_4e19c0:
mov eax, dword ptr [edi + 094h]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_4e19d2
lea eax, [edx + 030h]
jmp short loc_4e19d5
loc_4e19d2:
add eax, 4
loc_4e19d5:
mov edx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [eax]
push 03D70D845h
push 0A0h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
push ecx
lea esi, [edi + 8]
mov dword ptr [edx + 4], ebp
push ebx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [edi + 094h]
push ecx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e1a31:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
