.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
public sub_4e17e0
public loc_4e185a
public loc_4e1877
public loc_4e187a
public loc_4e18d8
.text segment byte public use32 'CODE'
sub_4e17e0:
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 094h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 2
jne near ptr loc_4e18d8
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + esi*1]
mov dword ptr [esp + 010h], edx
push 3
push -3
fild dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 018h]
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
add esp, 8
push 029h
push 0
fadd dword ptr [esp + 018h]
mov ecx, offset AEAudioHardware
fstp dword ptr [esp + 018h]
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e185a
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
ret 0Ch
loc_4e185a:
mov eax, dword ptr [edi + 094h]
mov ecx, dword ptr [eax + 014h]
xor edx, edx
cmp esi, 038h
setne dl
add edx, 7
test ecx, ecx
je short loc_4e1877
lea eax, [ecx + 030h]
jmp short loc_4e187a
loc_4e1877:
add eax, 4
loc_4e187a:
mov ecx, dword ptr [esp + 018h]
mov ebx, dword ptr [eax]
push 0
push 03D70D845h
push 080h
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 028h]
push 03F800000h
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ecx + 4], ebx
push edx
lea esi, [edi + 8]
mov dword ptr [ecx + 8], eax
push 029h
mov ecx, esi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [edi + 094h]
push ecx
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e18d8:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
