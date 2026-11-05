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
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern sub_4da510:near
extern sub_506eb0:near
extern unk_858c54:byte
public sub_4e1cc0
public loc_4e1d4a
public loc_4e1d86
public loc_4e1d8f
public loc_4e1d99
public loc_4e1da3
public loc_4e1dad
public loc_4e1db7
public loc_4e1dc9
public loc_4e1dd3
public loc_4e1ddd
public loc_4e1de7
public loc_4e1df1
public loc_4e1dfb
public loc_4e1e0d
public loc_4e1e15
public loc_4e1e43
public loc_4e1e59
public loc_4e1e5e
public loc_4e1e6c
public loc_4e1e7a
public loc_4e1e88
public loc_4e1e9e
public loc_4e1ea6
public loc_4e1eaa
public loc_4e1eb4
public loc_4e1ec0
public loc_4e1edb
public loc_4e1ee5
public loc_4e1eef
public loc_4e1f05
public loc_4e1f17
public loc_4e1f43
public loc_4e1f5d
public loc_4e1f77
public loc_4e1f89
public loc_4e1fa0
public loc_4e1fb7
public loc_4e1fca
public loc_4e1fe0
public loc_4e2003
public loc_4e2006
public loc_4e202b
public loc_4e203d
public loc_4e2040
public loc_4e206e
public loc_4e2095
public loc_4e2098
public loc_4e20bd
public loc_4e20c0
public loc_4e2144
public loc_4e2159
public loc_4e2164
public loc_4e216d
public loc_4e2181
public loc_4e2184
public loc_4e2207
public loc_4e221c
public loc_4e2227
public loc_4e2234
public loc_4e2268
public loc_4e2298
public loc_4e22b8
public loc_4e22d0
public loc_4e22e0
public loc_4e22f8
public loc_4e2308
public loc_4e231c
public loc_4e2328
.text segment byte public use32 'CODE'
sub_4e1cc0:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 094h]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
push edi
lea edi, [ecx + eax*1 + 05A0h]
test edi, edi
mov dword ptr [esp + 018h], 5
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0C0400000h
mov dword ptr [esp + 01Ch], 03D70D845h
db 0Fh,084h,01Fh,05h,00h,00h ; je 0x4e2227
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4e1d4a
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
db 0Fh,085h,0F8h,04h,00h,00h ; jne 0x4e2227
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 014h
loc_4e1d4a:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
mov eax, dword ptr [esp + 028h]
movsx ecx, byte ptr [edx + eax*1]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [edi]
cmp ecx, 02Dh
fild dword ptr [esp + 020h]
mov ebp, 03Ah
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 020h]
db 0Fh,087h,095h,00h,00h,00h ; ja 0x4e1e0d
db 0Fh,0B6h,091h ; movzx edx, byte ptr [ecx + 0x4e2268]
dd offset loc_4e2268
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4e2234]
dd offset loc_4e2234
loc_4e1d86:
mov dword ptr [esp + 034h], ebp
jmp near ptr loc_4e1e15
loc_4e1d8f:
mov dword ptr [esp + 034h], 02Ch
jmp short loc_4e1e15
loc_4e1d99:
mov dword ptr [esp + 034h], 030h
jmp short loc_4e1e15
loc_4e1da3:
mov dword ptr [esp + 034h], 023h
jmp short loc_4e1e15
loc_4e1dad:
mov dword ptr [esp + 034h], 043h
jmp short loc_4e1e15
loc_4e1db7:
mov dword ptr [esp + 034h], 039h
mov dword ptr [esp + 01Ch], 03CF5C28Fh
jmp short loc_4e1e15
loc_4e1dc9:
mov dword ptr [esp + 034h], 022h
jmp short loc_4e1e15
loc_4e1dd3:
mov dword ptr [esp + 034h], 04Bh
jmp short loc_4e1e15
loc_4e1ddd:
mov dword ptr [esp + 034h], 038h
jmp short loc_4e1e15
loc_4e1de7:
mov dword ptr [esp + 034h], 02Eh
jmp short loc_4e1e15
loc_4e1df1:
mov dword ptr [esp + 034h], 032h
jmp short loc_4e1e15
loc_4e1dfb:
mov dword ptr [esp + 034h], 036h
mov dword ptr [esp + 01Ch], 03D8F5C29h
jmp short loc_4e1e15
loc_4e1e0d:
mov dword ptr [esp + 034h], 0FFFFFFFFh
loc_4e1e15:
mov edi, dword ptr [esp + 02Ch]
test edi, edi
db 0Fh,084h,0A9h,01h,00h,00h ; je 0x4e1fca
mov dl, byte ptr [edi + 036h]
and dl, 7
mov ebx, 3
db 03Ah,0D3h ; cmp dl, bl
db 0Fh,085h,096h,01h,00h,00h ; jne 0x4e1fca
add eax, -03Dh
cmp eax, 7
db 077h,01Dh ; ja 0x4e1e59
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e2298]
dd offset loc_4e2298
loc_4e1e43:
lea eax, [ecx - 1]
cmp eax, 0Dh
db 077h,02Fh ; ja 0x4e1e7a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4e22d0]
dd offset loc_4e22d0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e22b8]
dd offset loc_4e22b8
loc_4e1e59:
or ebx, 0FFFFFFFFh
db 0EBh,056h ; jmp 0x4e1eb4
loc_4e1e5e:
push 02Bh
mov dword ptr [esp + 014h], 0C1200000h
push 028h
db 0EBh,03Eh ; jmp 0x4e1eaa
loc_4e1e6c:
push 02Bh
mov dword ptr [esp + 014h], 03F800000h
push 028h
db 0EBh,030h ; jmp 0x4e1eaa
loc_4e1e7a:
push 02Bh
mov dword ptr [esp + 014h], 0C1700000h
push 028h
db 0EBh,022h ; jmp 0x4e1eaa
loc_4e1e88:
lea eax, [ecx - 1]
cmp eax, 0Dh
db 077h,055h ; ja 0x4e1ee5
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4e22f8]
dd offset loc_4e22f8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e22e0]
dd offset loc_4e22e0
loc_4e1e9e:
mov dword ptr [esp + 010h], 0C1200000h
loc_4e1ea6:
push 027h
push 024h
loc_4e1eaa:
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov ebx, eax
loc_4e1eb4:
cmp word ptr [esp + 034h], 0
db 0Fh,08Ch,0A4h,02h,00h,00h ; jl 0x4e2164
loc_4e1ec0:
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
xor ebp, ebp
cmp ecx, ebp
db 0Fh,084h,0EAh,01h,00h,00h ; je 0x4e20bd
lea eax, [ecx + 030h]
db 0E9h,0E5h,01h,00h,00h ; jmp 0x4e20c0
loc_4e1edb:
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_4e1ea6
loc_4e1ee5:
mov dword ptr [esp + 010h], 0C1700000h
jmp short loc_4e1ea6
loc_4e1eef:
lea eax, [ecx - 4]
cmp eax, 0Ah
db 077h,066h ; ja 0x4e1f5d
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x4e231c]
dd offset loc_4e231c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x4e2308]
dd offset loc_4e2308
loc_4e1f05:
mov ebx, 051h
mov dword ptr [esp + 014h], 0C1100000h
db 0E9h,056h,02h,00h,00h ; jmp 0x4e216d
loc_4e1f17:
push ebx
push 01Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,0FBh,02h,00h,00h ; je 0x4e2227
push 9
push 7
mov dword ptr [esp + 020h], ebx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov ebx, eax
db 0E9h,021h,02h,00h,00h ; jmp 0x4e2164
loc_4e1f43:
mov dword ptr [esp + 010h], 0C1200000h
mov ebx, 052h
mov dword ptr [esp + 014h], 0C0C00000h
db 0E9h,057h,0FFh,0FFh,0FFh ; jmp 0x4e1eb4
loc_4e1f5d:
mov dword ptr [esp + 010h], 0C1700000h
mov ebx, 052h
mov dword ptr [esp + 014h], 0C0C00000h
db 0E9h,03Dh,0FFh,0FFh,0FFh ; jmp 0x4e1eb4
loc_4e1f77:
mov ebx, 052h
mov dword ptr [esp + 014h], 0C0C00000h
db 0E9h,0E4h,01h,00h,00h ; jmp 0x4e216d
loc_4e1f89:
push 02Bh
push 028h
mov dword ptr [esp + 03Ch], ebp
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov ebx, eax
db 0E9h,020h,0FFh,0FFh,0FFh ; jmp 0x4e1ec0
loc_4e1fa0:
push 027h
push 024h
mov dword ptr [esp + 03Ch], ebp
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov ebx, eax
db 0E9h,09h,0FFh,0FFh,0FFh ; jmp 0x4e1ec0
loc_4e1fb7:
push 03Eh
push 03Bh
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov ebx, eax
db 0E9h,09Ah,01h,00h,00h ; jmp 0x4e2164
loc_4e1fca:
add eax, -03Dh
or ebx, 0FFFFFFFFh
cmp eax, 7
db 0Fh,087h,0DBh,0FEh,0FFh,0FFh ; ja 0x4e1eb4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e2328]
dd offset loc_4e2328
loc_4e1fe0:
mov ebp, dword ptr [esp + 030h]
push ebp
call near ptr sub_4da510
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_4e2003
add ecx, 030h
jmp short loc_4e2006
loc_4e2003:
lea ecx, [eax + 4]
loc_4e2006:
push 0
push 1
push 03F800000h
push 03F800000h
push 0
push ecx
push ebp
push 03Eh
push edi
push eax
mov ecx, offset AudioEngine
call near ptr sub_506eb0
db 0E9h,089h,0FEh,0FFh,0FFh ; jmp 0x4e1eb4
loc_4e202b:
mov esi, dword ptr [esi + 094h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4e203d
add eax, 030h
jmp short loc_4e2040
loc_4e203d:
lea eax, [esi + 4]
loc_4e2040:
push 0
push 1
push 03F800000h
push 03F800000h
push 0
push eax
mov eax, dword ptr [esp + 048h]
push eax
push 03Eh
push edi
push esi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 014h
loc_4e206e:
mov dword ptr [esp + 034h], ebp
mov ebp, dword ptr [esp + 030h]
push ebp
call near ptr sub_4da510
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_4e2095
add ecx, 030h
jmp short loc_4e2098
loc_4e2095:
lea ecx, [eax + 4]
loc_4e2098:
push 0
push 1
push 03F800000h
push 03F800000h
push 0
push ecx
push ebp
push 03Eh
push edi
push eax
mov ecx, offset AudioEngine
call near ptr sub_506eb0
db 0E9h,03h,0FEh,0FFh,0FFh ; jmp 0x4e1ec0
loc_4e20bd:
add eax, 4
loc_4e20c0:
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 010h]
push ebp
push ecx
mov ecx, dword ptr [eax]
push 080h
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 060h]
push esi
push ecx
lea edi, [esi + 8]
push 5
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esi + 094h]
push edx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov eax, dword ptr [esp + 038h]
cmp eax, ebp
jbe short loc_4e2159
mov dword ptr [esi + 028h], ebp
mov dword ptr [esi + 024h], ebp
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
test ecx, ecx
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
jge short loc_4e2144
fadd dword ptr ds:[unk_858c54]
loc_4e2144:
mov edx, dword ptr [esp + 028h]
push 1
fstp dword ptr [esi + 018h]
push 4
mov ecx, edi
mov dword ptr [esi + 014h], edx
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
loc_4e2159:
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e2164:
test bx, bx
jl near ptr loc_4e2227
loc_4e216d:
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
xor ebp, ebp
cmp ecx, ebp
je short loc_4e2181
lea eax, [ecx + 030h]
jmp short loc_4e2184
loc_4e2181:
add eax, 4
loc_4e2184:
fld dword ptr [esp + 020h]
mov edx, dword ptr [eax]
fadd dword ptr [esp + 014h]
push ebp
push 03D70D845h
push 080h
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
sub esp, 010h
fstp dword ptr [esp + 0Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push esi
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 048h]
push ebx
lea edi, [esi + 8]
push ecx
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esi + 094h]
push edx
mov ecx, edi
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
mov eax, dword ptr [esp + 038h]
cmp eax, ebp
jbe short loc_4e221c
mov dword ptr [esi + 028h], ebp
mov dword ptr [esi + 024h], ebp
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
test ecx, ecx
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
jge short loc_4e2207
fadd dword ptr ds:[unk_858c54]
loc_4e2207:
mov edx, dword ptr [esp + 028h]
push 1
fstp dword ptr [esi + 018h]
push 4
mov ecx, edi
mov dword ptr [esi + 014h], edx
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
loc_4e221c:
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4e2227:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 014h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e2234:
dd offset loc_4e1d86
dd offset loc_4e1d8f
dd offset loc_4e1d99
dd offset loc_4e1da3
dd offset loc_4e1db7
dd offset loc_4e1dc9
dd offset loc_4e1dd3
dd offset loc_4e1dad
dd offset loc_4e1ddd
dd offset loc_4e1df1
dd offset loc_4e1dfb
dd offset loc_4e1de7
dd offset loc_4e1e0d
loc_4e2268:
db 00h,01h,02h,03h,04h,05h,06h,07h,08h,0Ch,09h,09h,09h,09h,0Ah,0Bh
db 01h,01h,01h,0Ch,0Ch,0Ch,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,0Ch,0Ch,01h,01h,01h,01h,01h,01h,01h,00h,00h,08Bh,0FFh
loc_4e2298:
dd offset loc_4e1e43
dd offset loc_4e1e88
dd offset loc_4e1eef
dd offset loc_4e1f77
dd offset loc_4e1f89
dd offset loc_4e1fa0
dd offset loc_4e1f89
dd offset loc_4e1fb7
loc_4e22b8:
dd offset loc_4e1e6c
dd offset loc_4e1f05
dd offset loc_4e1e5e
dd offset loc_4e1f17
dd offset loc_4e1e59
dd offset loc_4e1e7a
loc_4e22d0:
db 00h,05h,05h,01h,02h,05h,05h,01h,03h,05h,05h,05h,05h,04h,08Bh,0FFh
loc_4e22e0:
dd offset loc_4e1edb
dd offset loc_4e1f05
dd offset loc_4e1e9e
dd offset loc_4e1f17
dd offset loc_4e1e59
dd offset loc_4e1ee5
loc_4e22f8:
db 00h,05h,05h,01h,02h,05h,05h,01h,03h,05h,05h,05h,05h,04h,08Bh,0FFh
loc_4e2308:
dd offset loc_4e1f05
dd offset loc_4e1f43
dd offset loc_4e1f17
dd offset loc_4e1e59
dd offset loc_4e1f5d
loc_4e231c:
db 00h,01h,04h,04h,00h,02h,04h,04h,04h,04h,03h,090h
loc_4e2328:
dd offset loc_4e1fe0
dd offset loc_4e1fe0
dd offset loc_4e1fe0
dd offset loc_4e202b
dd offset loc_4e206e
dd offset loc_4e206e
dd offset loc_4e206e
dd offset loc_4e202b
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
