.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _CSurfaceData__isAudConcrete:near
extern _CSurfaceData__isAudGrass:near
extern _CSurfaceData__isAudGravel:near
extern _CSurfaceData__isAudLongGrass:near
extern _CSurfaceData__isAudMetal:near
extern _CSurfaceData__isAudSand:near
extern _CSurfaceData__isAudTile:near
extern _CSurfaceData__isAudWater:near
extern _CSurfaceData__isAudWood:near
extern _Z13FindPlayerPedi:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern g_surfaceInfos:byte
extern sub_4ef520:near
extern sub_4efc60:near
extern unk_858b3c:byte
public sub_4e13a0
public loc_4e14e7
public loc_4e14f5
public loc_4e14fe
public loc_4e150c
public loc_4e1553
public loc_4e1561
public loc_4e156a
public loc_4e15b1
public loc_4e15bf
public loc_4e15c8
public loc_4e160f
public loc_4e161d
public loc_4e1623
public loc_4e166a
public loc_4e1678
public loc_4e167c
public loc_4e1686
public loc_4e168b
public loc_4e169c
public loc_4e16b1
public loc_4e16d8
public loc_4e16e6
public loc_4e16ec
public loc_4e16f7
public loc_4e1718
public loc_4e172d
public loc_4e1751
public loc_4e175a
public loc_4e175f
public loc_4e1774
public loc_4e1777
public loc_4e17d3
.text segment byte public use32 'CODE'
sub_4e13a0:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 094h]
mov ecx, dword ptr [eax + 046Ch]
push ebp
push esi
xor ebp, ebp
test ch, 2
push edi
jne near ptr loc_4e17d3
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + ecx*1]
mov dword ptr [esp + 014h], eax
push 3
push -3
fild dword ptr [esp + 01Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
push -1
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [ebx + 094h]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_4e172d
movzx ecx, byte ptr [esp + 020h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne near ptr loc_4e16f7
mov edx, dword ptr [ebx + 094h]
movzx eax, byte ptr [edx + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne near ptr loc_4e16f7
mov ecx, dword ptr [ebx + 094h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudConcrete
test al, al
jne near ptr loc_4e1686
mov eax, dword ptr [ebx + 094h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGrass
test al, al
jne near ptr loc_4e16b1
mov edx, dword ptr [ebx + 094h]
movzx eax, byte ptr [edx + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudLongGrass
test al, al
jne near ptr loc_4e16b1
mov ecx, dword ptr [ebx + 094h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudSand
test al, al
je short loc_4e150c
push 01Eh
push 4
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e14fe
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e14e7
dec eax
jne short loc_4e14f5
loc_4e14e7:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e14f5:
push 01Eh
push 4
jmp near ptr loc_4e167c
loc_4e14fe:
push 3
mov esi, 01Eh
push 0
jmp near ptr loc_4e175a
loc_4e150c:
mov eax, dword ptr [ebx + 094h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGravel
test al, al
je short loc_4e156a
push 01Eh
push 2
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e16ec
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e1553
dec eax
jne short loc_4e1561
loc_4e1553:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e1561:
push 01Eh
push 2
jmp near ptr loc_4e167c
loc_4e156a:
mov edx, dword ptr [ebx + 094h]
movzx eax, byte ptr [edx + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWood
test al, al
je short loc_4e15c8
push 01Eh
push 6
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e16ec
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e15b1
dec eax
jne short loc_4e15bf
loc_4e15b1:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e15bf:
push 01Eh
push 6
jmp near ptr loc_4e167c
loc_4e15c8:
mov ecx, dword ptr [ebx + 094h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudTile
test al, al
je short loc_4e1623
push 01Eh
push 5
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e16ec
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e160f
dec eax
jne short loc_4e161d
loc_4e160f:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e161d:
push 01Eh
push 5
jmp short loc_4e167c
loc_4e1623:
mov eax, dword ptr [ebx + 094h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudMetal
test al, al
mov ecx, offset AEAudioHardware
je short loc_4e168b
push 01Eh
push 3
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e16ec
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e166a
dec eax
jne short loc_4e1678
loc_4e166a:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e1678:
push 01Eh
push 3
loc_4e167c:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4e1686:
mov ecx, offset AEAudioHardware
loc_4e168b:
push 029h
push 0
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e1751
loc_4e169c:
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
ret 010h
loc_4e16b1:
push 01Eh
push 1
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e16ec
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4ef520
movsx eax, ax
dec eax
je short loc_4e16d8
dec eax
jne short loc_4e16e6
loc_4e16d8:
push 0
push 01Eh
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4e16e6:
push 01Eh
push 1
jmp short loc_4e167c
loc_4e16ec:
push 4
mov esi, 01Eh
push 0
jmp short loc_4e175a
loc_4e16f7:
push 020h
push 080h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e1718
push 020h
push 080h
jmp near ptr loc_4e167c
loc_4e1718:
push 4
push 0
mov esi, 020h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ebp, 032h
jmp short loc_4e175f
loc_4e172d:
push 029h
push 0
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4e169c
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 014h]
loc_4e1751:
push 5
push 1
mov esi, 029h
loc_4e175a:
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
loc_4e175f:
mov ecx, dword ptr [ebx + 094h]
mov edx, dword ptr [ecx + 014h]
add esp, 8
test edx, edx
je short loc_4e1774
lea ecx, [edx + 030h]
jmp short loc_4e1777
loc_4e1774:
add ecx, 4
loc_4e1777:
mov edx, dword ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [ecx]
push 03D70D845h
push 0A0h
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 02Ch]
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push ebx
mov dword ptr [edx + 4], ebp
push eax
lea edi, [ebx + 8]
mov dword ptr [edx + 8], ecx
push esi
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [ebx + 094h]
push edx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e17d3:
pop edi
pop esi
pop ebp
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
