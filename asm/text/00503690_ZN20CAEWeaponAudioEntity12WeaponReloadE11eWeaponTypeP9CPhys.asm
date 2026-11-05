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
public _ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali
public loc_5036eb
public loc_503702
public loc_50371c
public loc_503733
public loc_503746
public loc_503759
public loc_503770
public loc_50378e
public loc_5037a1
public loc_5037b2
public loc_5037d8
public loc_5037db
public loc_503830
public loc_503838
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity12WeaponReloadE11eWeaponTypeP9CPhysicali:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
mov ebx, ecx
mov dword ptr [esp + 010h], 0
db 0Fh,084h,085h,01h,00h,00h ; je 0x503830
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_5036eb
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
db 0Fh,085h,05Eh,01h,00h,00h ; jne 0x503830
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
loc_5036eb:
mov eax, dword ptr [esp + 018h]
add eax, -016h
cmp eax, 0Ch
db 0Fh,087h,035h,01h,00h,00h ; ja 0x503830
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x503838]
dd offset loc_503838
loc_503702:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
dec ecx
and ecx, 0FFFFFFF5h
add ecx, 042h
jmp near ptr loc_5037b2
loc_50371c:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
sete cl
lea ecx, [ecx*4 + 033h]
jmp short loc_5037b2
loc_503733:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
add ecx, 01Fh
jmp short loc_5037b2
loc_503746:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
add ecx, 054h
jmp short loc_5037b2
loc_503759:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
dec ecx
and ecx, 017h
add ecx, 020h
jmp short loc_5037b2
loc_503770:
mov eax, dword ptr [esp + 020h]
cmp eax, 092h
jne near ptr loc_503830
mov ecx, 020h
mov dword ptr [esp + 010h], 0C0C00000h
jmp short loc_5037b2
loc_50378e:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
add ecx, 047h
jmp short loc_5037b2
loc_5037a1:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
cmp eax, 092h
setne cl
add ecx, 045h
loc_5037b2:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + eax*1]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
fild dword ptr [esp + 020h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 020h]
je short loc_5037d8
add eax, 030h
jmp short loc_5037db
loc_5037d8:
lea eax, [edi + 4]
loc_5037db:
mov edx, dword ptr [esp + 020h]
mov ebp, dword ptr [eax]
push 0
push 0
push 080h
push 0
push 03F800000h
push 03F800000h
push 03F28F5C3h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push ebx
push ecx
lea esi, [ebx + 8]
mov dword ptr [edx + 4], ebp
push 5
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, esi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503830:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
loc_503838:
dd offset loc_503702
dd offset loc_503702
dd offset loc_50371c
dd offset loc_50378e
dd offset loc_5037a1
dd offset loc_50378e
dd offset loc_503746
dd offset loc_503746
dd offset loc_503733
dd offset loc_503733
dd offset loc_503746
dd offset loc_503770
dd offset loc_503759
nop
nop
nop
nop
.text ends
end
