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
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4e2bb0:near
extern sub_4e13a0:near
extern sub_4e17e0:near
extern sub_4e18e0:near
extern sub_4e1a40:near
extern sub_4e1cc0:near
extern sub_4e2350:near
extern sub_4e26a0:near
extern sub_4e2790:near
public _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
public loc_4e2c1a
public loc_4e2c3f
public loc_4e2c5c
public loc_4e2c69
public loc_4e2c86
public loc_4e2cb3
public loc_4e2cc0
public loc_4e2ccd
public loc_4e2cda
public loc_4e2d35
public loc_4e2d38
public loc_4e2dd7
public loc_4e2dda
public def_4E2C13
public jpt_4E2C13
public loc_4e2e9c
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:
push -1
push offset _eh_handler_4e2bb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebp
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 018h], 0
mov al, byte ptr [esi + 07Ch]
test al, al
mov dword ptr [esp + 08Ch], 0
db 0Fh,084h,05Bh,02h,00h,00h ; je 0x4e2e46
mov eax, dword ptr [esi + 094h]
test eax, eax
db 0Fh,084h,04Dh,02h,00h,00h ; je 0x4e2e46
mov eax, dword ptr [esp + 094h]
lea ecx, [eax - 036h]
cmp ecx, 041h
db 0Fh,087h,03Ah,02h,00h,00h ; ja 0x4e2e46
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x4e2e9c]
dd offset loc_4e2e9c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e2e74]
dd offset jpt_4E2C13
loc_4e2c1a:
mov edx, dword ptr [esp + 0A4h]
mov ecx, dword ptr [esp + 09Ch]
push edx
mov edx, dword ptr [esp + 09Ch]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_4e13a0
jmp near ptr def_4E2C13
loc_4e2c3f:
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 098h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_4e17e0
jmp near ptr def_4E2C13
loc_4e2c5c:
push eax
mov ecx, esi
call near ptr sub_4e18e0
jmp near ptr def_4E2C13
loc_4e2c69:
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [esp + 0A8h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_4e1a40
jmp near ptr def_4E2C13
loc_4e2c86:
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 0A8h]
push edx
mov edx, dword ptr [esp + 0A8h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr sub_4e1cc0
jmp near ptr def_4E2C13
loc_4e2cb3:
push eax
mov ecx, esi
call near ptr sub_4e2350
jmp near ptr def_4E2C13
loc_4e2cc0:
push eax
mov ecx, esi
call near ptr sub_4e26a0
jmp near ptr def_4E2C13
loc_4e2ccd:
push eax
mov ecx, esi
call near ptr sub_4e2790
jmp near ptr def_4E2C13
loc_4e2cda:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 077h]
mov dword ptr [esp + 0Ch], ecx
push 2
push 027h
fild dword ptr [esp + 014h]
mov ecx, offset AEAudioHardware
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 014h]
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4E2C13
push esi
push 077h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4E2C13
mov ebp, dword ptr [esp + 0A0h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4e2d35
add eax, 030h
jmp short loc_4e2d38
loc_4e2d35:
lea eax, [ebp + 4]
loc_4e2d38:
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 01Dh
push 2
lea ecx, [esp + 048h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 09Ch]
lea edx, [esp + 010h]
mov dword ptr [esp + 02Ch], ecx
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 034h], 03D75C290h
mov dword ptr [esp + 02Ch], 03FC00000h
mov dword ptr [esp + 020h], 077h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push esi
push 079h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4E2C13
push 031h
push 02Fh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [ebp + 014h]
add esp, 8
test ecx, ecx
je short loc_4e2dd7
add ecx, 030h
jmp short loc_4e2dda
loc_4e2dd7:
lea ecx, [ebp + 4]
loc_4e2dda:
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edi
mov edi, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 4], edi
push eax
mov dword ptr [edx + 8], ecx
push 2
lea ecx, [esp + 048h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 09Ch]
lea eax, [esp + 010h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 034h], 03D75C290h
mov dword ptr [esp + 02Ch], 03FC00000h
mov dword ptr [esp + 020h], 079h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
def_4E2C13:
lea ecx, [esp + 010h]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 084h
ret 01Ch
jpt_4E2C13:
dd offset loc_4e2c1a
dd offset loc_4e2c3f
dd offset loc_4e2c5c
dd offset loc_4e2c69
dd offset loc_4e2c86
dd offset loc_4e2cb3
dd offset loc_4e2cc0
dd offset loc_4e2ccd
dd offset loc_4e2cda
dd offset def_4E2C13
loc_4e2e9c:
db 00h,00h,01h,01h,02h,02h,03h,04h,04h,04h,04h,04h,04h,04h,04h,05h
db 05h,05h,05h,05h,06h,06h,07h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h,09h
db 09h,08h,090h,090h
.text ends
end
