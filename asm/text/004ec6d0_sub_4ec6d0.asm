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
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern sub_4dc670:near
public sub_4ec6d0
public loc_4ec715
public loc_4ec77a
public loc_4ec787
public loc_4ec841
public loc_4ec84b
public loc_4ec86f
public loc_4ec874
public loc_4ec8e2
public loc_4ec8f4
.text segment byte public use32 'CODE'
sub_4ec6d0:
sub esp, 010h
push ebx
mov bl, byte ptr [esp + 028h]
cmp bl, 2
push ebp
push esi
push edi
mov ebp, ecx
mov byte ptr [esp + 013h], 0
jb near ptr loc_4ec8f4
cmp bl, 4
jae near ptr loc_4ec8f4
mov al, byte ptr [esp + 038h]
test al, al
mov esi, dword ptr [esp + 024h]
je short loc_4ec715
push ebp
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_4ec8f4
loc_4ec715:
movzx ax, bl
xor ecx, ecx
add eax, 01Ah
push eax
mov dword ptr [esp + 03Ch], eax
movzx eax, bl
shl eax, 5
mov cx, word ptr [eax + ebp*1 + 0A8h]
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4ec8f4
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
mov ebx, dword ptr [esp + 02Ch]
test ebx, ebx
movzx eax, si
mov dword ptr [esp + 024h], eax
movsx eax, byte ptr [eax + edx*1]
mov dword ptr [esp + 034h], eax
fild dword ptr [esp + 034h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 034h]
je short loc_4ec787
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4ec77a
lea edx, [ebx + 4]
loc_4ec77a:
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edi, dword ptr [edx + 8]
jmp near ptr loc_4ec874
loc_4ec787:
mov esi, dword ptr [esp + 028h]
lea ecx, [esp + 014h]
push ecx
push esi
mov dword ptr [esp + 01Ch], 0C47A0000h
mov dword ptr [esp + 020h], 0C47A0000h
mov dword ptr [esp + 024h], 0C47A0000h
call near ptr sub_4dc670
add esp, 8
test al, al
jne near ptr loc_4ec84b
lea edx, [esp + 014h]
push edx
push esi
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec84b
lea eax, [esp + 014h]
push eax
push esi
mov dword ptr [esp + 01Ch], 0BF800000h
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec841
lea ecx, [esp + 014h]
push ecx
push esi
mov dword ptr [esp + 01Ch], 03F800000h
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr sub_4dc670
add esp, 8
test al, al
jne short loc_4ec841
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [esi + 8]
jmp short loc_4ec874
loc_4ec841:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [esi + 8]
jmp short loc_4ec86f
loc_4ec84b:
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 03F800000h
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov edi, dword ptr [esp + 01Ch]
loc_4ec86f:
mov byte ptr [esp + 013h], 1
loc_4ec874:
mov edx, dword ptr [esp + 044h]
push 0
push 0
push 0
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 058h]
push edx
mov edx, dword ptr [esp + 050h]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 064h]
push ebp
push eax
lea esi, [ebp + 8]
push ecx
mov ecx, esi
mov dword ptr [edx + 8], edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
movzx dx, byte ptr [esp + 013h]
mov ecx, esi
mov word ptr [ebp + 05Eh], 6
push edx
push 1
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
test ebx, ebx
je short loc_4ec8e2
push 1
push 080h
mov ecx, esi
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
push ebx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
loc_4ec8e2:
mov eax, dword ptr [esp + 024h]
push esi
mov ecx, offset AESoundManager
mov dword ptr [ebp + 014h], eax
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4ec8f4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 024h
db 090h,090h
.text ends
end
