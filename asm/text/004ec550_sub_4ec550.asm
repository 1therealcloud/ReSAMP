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
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern sub_4dc670:near
public sub_4ec550
public loc_4ec5ae
public loc_4ec5b8
public loc_4ec5d1
public loc_4ec605
public loc_4ec62e
public loc_4ec6a5
public loc_4ec6b8
.text segment byte public use32 'CODE'
sub_4ec550:
sub esp, 010h
mov eax, dword ptr [esp + 014h]
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 028h]
push eax
push ecx
mov ecx, offset AEAudioHardware
mov byte ptr [esp + 01Bh], 0
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4ec6b8
movzx eax, word ptr [esp + 030h]
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [eax + edx*1]
mov ebx, dword ptr [esp + 038h]
test ebx, ebx
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 028h]
je short loc_4ec5b8
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4ec5ae
lea edx, [ebx + 4]
loc_4ec5ae:
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov ebp, dword ptr [edx + 8]
jmp short loc_4ec62e
loc_4ec5b8:
mov esi, dword ptr [esp + 034h]
mov ecx, dword ptr [esi]
mov eax, 0C47A0000h
cmp ecx, eax
jne short loc_4ec5d1
cmp dword ptr [esi + 4], eax
jne short loc_4ec5d1
cmp dword ptr [esi + 8], eax
je short loc_4ec605
loc_4ec5d1:
lea ecx, [esp + 014h]
push ecx
push esi
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec605
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov ebp, dword ptr [esi + 8]
jmp short loc_4ec62e
loc_4ec605:
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 03F800000h
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov ebp, dword ptr [esp + 01Ch]
mov byte ptr [esp + 013h], 1
loc_4ec62e:
mov edx, dword ptr [esp + 040h]
push 0
push 0
push 0
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 060h]
push edx
mov edx, dword ptr [esp + 044h]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 050h]
push edi
push eax
lea esi, [edi + 8]
push ecx
mov ecx, esi
mov dword ptr [edx + 8], ebp
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
movzx ax, byte ptr [esp + 013h]
mov dx, word ptr [esp + 044h]
mov ecx, esi
mov word ptr [edi + 064h], dx
mov word ptr [edi + 05Eh], 026h
push eax
push 1
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
test ebx, ebx
je short loc_4ec6a5
push 1
push 080h
mov ecx, esi
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
loc_4ec6a5:
movzx eax, word ptr [esp + 030h]
push esi
mov ecx, offset AESoundManager
mov dword ptr [edi + 014h], eax
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4ec6b8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
