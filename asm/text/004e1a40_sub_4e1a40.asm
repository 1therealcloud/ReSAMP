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
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern unk_858b18:byte
extern unk_858c54:byte
extern unk_859024:byte
extern unk_85a5c0:byte
public sub_4e1a40
public loc_4e1abd
public loc_4e1ae8
public loc_4e1aed
public loc_4e1af1
public loc_4e1b08
public loc_4e1b17
public loc_4e1b26
public loc_4e1b33
public loc_4e1b48
public loc_4e1b5d
public loc_4e1b74
public loc_4e1b8b
public loc_4e1b94
public loc_4e1ba6
public loc_4e1ba9
public loc_4e1c2b
public loc_4e1c3c
public loc_4e1c51
public loc_4e1c55
public loc_4e1c60
public loc_4e1c7c
public loc_4e1cac
.text segment byte public use32 'CODE'
sub_4e1a40:
sub esp, 8
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 094h]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
push edi
lea edi, [ecx + eax*1 + 05A0h]
or ebx, 0FFFFFFFFh
test edi, edi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], 03F800000h
db 0Fh,084h,0DAh,01h,00h,00h ; je 0x4e1c55
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e1abd
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
db 0Fh,085h,0B3h,01h,00h,00h ; jne 0x4e1c55
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 0Ch
loc_4e1abd:
mov ebp, dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + ebp*1]
mov edi, dword ptr [edi]
cmp edi, 02Dh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
db 077h,013h ; ja 0x4e1aed
db 0Fh,0B6h,08Fh ; movzx ecx, byte ptr [edi + 0x4e1c7c]
dd offset loc_4e1c7c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e1c60]
dd offset loc_4e1c60
loc_4e1ae8:
mov ebx, 02Fh
loc_4e1aed:
fld dword ptr [esp + 014h]
loc_4e1af1:
mov eax, dword ptr [esp + 020h]
add eax, -040h
cmp eax, 4
db 0Fh,087h,08Ah,00h,00h,00h ; ja 0x4e1b8b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e1cac]
dd offset loc_4e1cac
loc_4e1b08:
mov ebx, 056h
mov dword ptr [esp + 010h], 03F2B851Fh
db 0EBh,0D6h ; jmp 0x4e1aed
loc_4e1b17:
mov ebx, 056h
mov dword ptr [esp + 010h], 03F570A3Dh
db 0EBh,0C7h ; jmp 0x4e1aed
loc_4e1b26:
fld dword ptr ds:[unk_859024]
mov ebx, 058h
db 0EBh,0BEh ; jmp 0x4e1af1
loc_4e1b33:
fld dword ptr ds:[unk_85a5c0]
mov ebx, 056h
mov dword ptr [esp + 010h], 03F570A3Dh
db 0EBh,0A9h ; jmp 0x4e1af1
loc_4e1b48:
fld dword ptr ds:[unk_85a5c0]
mov ebx, 057h
mov dword ptr [esp + 010h], 03F570A3Dh
db 0EBh,094h ; jmp 0x4e1af1
loc_4e1b5d:
fstp st(0)
mov ebx, 057h
fld dword ptr ds:[unk_85a5c0]
mov dword ptr [esp + 010h], 03F570A3Dh
jmp short loc_4e1b94
loc_4e1b74:
fstp st(0)
mov ebx, 057h
fld dword ptr ds:[unk_858b18]
mov dword ptr [esp + 010h], 03F570A3Dh
jmp short loc_4e1b94
loc_4e1b8b:
test bx, bx
jl near ptr loc_4e1c51
loc_4e1b94:
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e1ba6
lea eax, [ecx + 030h]
jmp short loc_4e1ba9
loc_4e1ba6:
add eax, 4
loc_4e1ba9:
mov edx, dword ptr [esp + 010h]
fxch st(1)
push 0
fadd st(0), st(1)
push 03D23D70Ah
push 080h
push 0
push 03F800000h
push edx
mov edx, dword ptr [eax]
push 03F800000h
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
fstp st(0)
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edx
push ebx
lea edi, [esi + 8]
mov dword ptr [ecx + 8], eax
push 5
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esi + 094h]
push ecx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
cmp eax, ecx
jbe short loc_4e1c3c
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 024h], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, eax
test edx, edx
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
jge short loc_4e1c2b
fadd dword ptr ds:[unk_858c54]
loc_4e1c2b:
push 1
fstp dword ptr [esi + 018h]
push 4
mov ecx, edi
mov dword ptr [esi + 014h], ebp
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
loc_4e1c3c:
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 0Ch
loc_4e1c51:
fstp st(0)
fstp st(0)
loc_4e1c55:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 0Ch
nop
loc_4e1c60:
dd offset loc_4e1b48
dd offset loc_4e1ae8
dd offset loc_4e1b17
dd offset loc_4e1b26
dd offset loc_4e1b08
dd offset loc_4e1b33
dd offset loc_4e1aed
loc_4e1c7c:
db 00h,00h,01h,02h,03h,04h,04h,02h,03h,00h,05h,05h,05h,05h,00h,01h
db 00h,00h,00h,06h,06h,06h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,06h,06h,00h,00h,00h,00h,00h,00h,00h,00h,00h,08Bh,0FFh
loc_4e1cac:
dd offset loc_4e1b5d
dd offset loc_4e1b5d
dd offset loc_4e1b5d
dd offset loc_4e1b74
dd offset loc_4e1b74
.text ends
end
