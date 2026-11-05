.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public sub_504aa0
public loc_504abf
public loc_504acc
public loc_504afd
public loc_504b00
public loc_504b5d
.text segment byte public use32 'CODE'
sub_504aa0:
push ebp
mov ebp, dword ptr [esp + 8]
test ebp, ebp
push esi
push edi
mov edi, ecx
je short loc_504abf
push 028h
push 024h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_504acc
loc_504abf:
mov byte ptr [edi + 080h], 4
pop edi
pop esi
pop ebp
ret 4
loc_504acc:
cmp byte ptr [edi + 080h], 3
je near ptr loc_504b5d
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 09Ah]
mov eax, dword ptr [ebp + 014h]
test eax, eax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
je short loc_504afd
add eax, 030h
jmp short loc_504b00
loc_504afd:
lea eax, [ebp + 4]
loc_504b00:
mov edx, dword ptr [esp + 010h]
push 0
push 0
push 084h
push 0
push 03F800000h
push 03F800000h
push 03F28F5C3h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], edx
push 2
lea esi, [edi + 8]
mov dword ptr [ecx + 8], eax
push 028h
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
mov dword ptr [edi + 014h], 0Ch
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504b5d:
mov byte ptr [edi + 080h], 3
pop edi
pop esi
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
