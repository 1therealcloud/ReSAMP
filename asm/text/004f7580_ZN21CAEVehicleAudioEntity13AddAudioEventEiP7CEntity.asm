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
extern sub_4f6150:near
public _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity
public loc_4f75f4
public loc_4f75f7
public loc_4f7661
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity:
push ebx
push esi
push edi
push 013h
mov esi, ecx
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4f7661
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4f7661
cmp dword ptr [esp + 010h], 05Dh
jne near ptr loc_4f7661
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 05Dh]
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
je near ptr loc_4f7661
push ebx
mov ecx, esi
call near ptr sub_4f6150
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_4f75f4
add eax, 030h
jmp short loc_4f75f7
loc_4f75f4:
lea eax, [ebx + 4]
loc_4f75f7:
fadd dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
sub esp, 010h
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 0Ch
lea edi, [esi + 8]
push 013h
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebx
mov ecx, edi
mov dword ptr [esi + 020h], 03F59999Ah
mov word ptr [esi + 05Eh], 084h
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 014h], 05Dh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4f7661:
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
