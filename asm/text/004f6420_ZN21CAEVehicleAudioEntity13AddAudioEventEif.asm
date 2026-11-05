.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern _ZN8CAESoundD2Ev:near
extern _ZN8CWeather14UnderWaternessE:byte
extern _eh_handler_4f6420:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b3c:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858c14:byte
extern unk_858ca0:byte
extern unk_8cbd74:byte
extern unk_8cbd78:byte
extern unk_8cbd7c:byte
extern unk_8cc1b4:byte
extern unk_8cc1b8:byte
extern unk_8cc1bc:byte
extern unk_b6b9c8:byte
extern unk_b6bac0:byte
extern unk_b6bac4:byte
public _ZN21CAEVehicleAudioEntity13AddAudioEventEif
public loc_4f64b3
public loc_4f64c6
public loc_4f64cd
public loc_4f64d4
public loc_4f64db
public def_4F64BF
public loc_4f64e7
public loc_4f64fe
public loc_4f6501
public loc_4f654d
public loc_4f6560
public loc_4f6567
public loc_4f656e
public loc_4f6575
public def_4F6559
public loc_4f6581
public loc_4f6592
public loc_4f65ac
public loc_4f65d1
public loc_4f65d4
public loc_4f65fa
public loc_4f661f
public loc_4f6622
public loc_4f6644
public loc_4f6669
public loc_4f666c
public loc_4f668c
public loc_4f668e
public loc_4f66b1
public loc_4f672d
public loc_4f6748
public loc_4f675d
public loc_4f67a4
public loc_4f67a7
public loc_4f6802
public loc_4f683c
public loc_4f6848
public loc_4f6863
public loc_4f6866
public loc_4f68ca
public loc_4f68f9
public loc_4f6903
public loc_4f6907
public loc_4f693e
public loc_4f6948
public loc_4f6957
public loc_4f695a
public loc_4f69c6
public loc_4f69f4
public loc_4f69fe
public loc_4f6a02
public loc_4f6a27
public loc_4f6a2a
public loc_4f6ac7
public loc_4f6aca
public loc_4f6b35
public loc_4f6b63
public loc_4f6b6d
public loc_4f6b71
public loc_4f6ba2
public loc_4f6ba5
public loc_4f6c10
public loc_4f6c3e
public loc_4f6c48
public loc_4f6c4c
public loc_4f6c71
public loc_4f6c74
public loc_4f6d11
public loc_4f6d14
public loc_4f6d7f
public loc_4f6dd2
public loc_4f6dd5
public loc_4f6e49
public loc_4f6e6d
public loc_4f6e70
public loc_4f6ecd
public loc_4f6f0e
public loc_4f6f11
public loc_4f6f6e
public loc_4f6faf
public loc_4f6fb2
public loc_4f701b
public loc_4f705c
public loc_4f705f
public loc_4f70c8
public loc_4f7109
public loc_4f710c
public loc_4f7169
public loc_4f71aa
public loc_4f71ad
public loc_4f720a
public loc_4f725b
public loc_4f725e
public loc_4f72ca
public loc_4f7333
public loc_4f7336
public loc_4f73aa
public loc_4f7413
public loc_4f7416
public loc_4f7485
public loc_4f748a
public def_4F64AC
public loc_4f749f
public jpt_4F64AC
public loc_4f751c
public jpt_4F64BF
public jpt_4F6559
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity13AddAudioEventEif:
push -1
push offset _eh_handler_4f6420
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 07Ch
push ebp
push esi
xor ebp, ebp
push edi
mov esi, ecx
mov dword ptr [esp + 01Ch], ebp
push 013h
push 08Ah
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 098h], ebp
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,031h,010h,00h,00h ; je 0x4f7494
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,01Bh,010h,00h,00h ; je 0x4f7494
push 3
push 01Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,05h,010h,00h,00h ; je 0x4f7494
mov eax, dword ptr [esp + 098h]
add eax, -04Eh
or edi, 0FFFFFFFFh
cmp eax, 02Ch
db 0Fh,087h,0EFh,0Fh,00h,00h ; ja 0x4f7494
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4f751c]
dd offset loc_4f751c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f74c4]
dd offset jpt_4F64AC
loc_4f64b3:
movsx eax, byte ptr [esi + 098h]
cmp eax, 4
db 077h,023h ; ja 0x4f64e2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f754c]
dd offset jpt_4F64BF
loc_4f64c6:
mov edx, 02Ah
jmp short loc_4f64e7
loc_4f64cd:
mov edx, 027h
jmp short loc_4f64e7
loc_4f64d4:
mov edx, 029h
jmp short loc_4f64e7
loc_4f64db:
mov edx, 02Bh
jmp short loc_4f64e7
def_4F64BF:
mov edx, 028h
loc_4f64e7:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [ecx + 04Eh]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
db 0E9h,094h,00h,00h,00h ; jmp 0x4f6592
loc_4f64fe:
add eax, 4
loc_4f6501:
mov ecx, dword ptr [esp + 0Ch]
mov edi, dword ptr [eax]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [ecx + 4], edi
push edx
mov dword ptr [ecx + 8], eax
push 013h
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 014h]
mov dword ptr [esp + 034h], 03CA3D70Ah
push ecx
db 0E9h,03Dh,0Fh,00h,00h ; jmp 0x4f748a
loc_4f654d:
movsx eax, byte ptr [esi + 098h]
cmp eax, 4
db 077h,023h ; ja 0x4f657c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f7560]
dd offset jpt_4F6559
loc_4f6560:
mov edx, 023h
jmp short loc_4f6581
loc_4f6567:
mov edx, 020h
jmp short loc_4f6581
loc_4f656e:
mov edx, 022h
jmp short loc_4f6581
loc_4f6575:
mov edx, 024h
jmp short loc_4f6581
def_4F6559:
mov edx, 021h
loc_4f6581:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 054h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
loc_4f6592:
mov eax, dword ptr [esi + 4]
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
db 0Fh,084h,05Ah,0FFh,0FFh,0FFh ; je 0x4f64fe
lea eax, [ecx + 030h]
db 0E9h,055h,0FFh,0FFh,0FFh ; jmp 0x4f6501
loc_4f65ac:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 05Ah]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f65d1
lea eax, [ecx + 030h]
jmp short loc_4f65d4
loc_4f65d1:
add eax, 4
loc_4f65d4:
mov ecx, dword ptr [esp + 0Ch]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
sub esp, 0Ch
mov edx, esp
push esi
push ebp
push 3
jmp near ptr loc_4f668e
loc_4f65fa:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 05Bh]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f661f
lea eax, [ecx + 030h]
jmp short loc_4f6622
loc_4f661f:
add eax, 4
loc_4f6622:
mov ecx, dword ptr [esp + 0Ch]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
sub esp, 0Ch
mov edx, esp
push esi
push 044h
jmp short loc_4f668c
loc_4f6644:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 05Ch]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f6669
lea eax, [ecx + 030h]
jmp short loc_4f666c
loc_4f6669:
add eax, 4
loc_4f666c:
mov ecx, dword ptr [esp + 0Ch]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
sub esp, 0Ch
mov edx, esp
push esi
push 035h
loc_4f668c:
push 2
loc_4f668e:
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 04Ch]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 014h]
push ecx
jmp near ptr loc_4f748a
loc_4f66b1:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 063h]
mov ecx, dword ptr [esi + 0CCh]
mov edx, dword ptr ds:[unk_8cbd7c]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
jb near ptr def_4F64AC
fld dword ptr [esp + 09Ch]
fcomp dword ptr ds:[unk_8cbd74]
fnstsw ax
test ah, 5
jnp near ptr def_4F64AC
fld dword ptr [esp + 09Ch]
fdiv dword ptr ds:[unk_8cbd78]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4f672d
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je near ptr def_4F64AC
loc_4f672d:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_4f6748
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_4f675d
loc_4f6748:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jne near ptr def_4F64AC
loc_4f675d:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp near ptr def_4F64AC
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
fadd dword ptr ds:[unk_b6b9c8]
add esp, 4
cmp ecx, ebp
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
je short loc_4f67a4
lea eax, [ecx + 030h]
jmp short loc_4f67a7
loc_4f67a4:
add eax, 4
loc_4f67a7:
mov ecx, dword ptr [esp + 010h]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 042h
push 2
lea ecx, [esp + 04Ch]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 014h]
push ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0CCh], edx
jmp near ptr def_4F64AC
loc_4f6802:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 064h]
mov ax, word ptr [esi + 0E0h]
cmp ax, di
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f683c
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push eax
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4f6848
loc_4f683c:
mov dword ptr [esp + 090h], edi
jmp near ptr loc_4f749f
loc_4f6848:
push 5
push 3
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [ecx + 014h]
add esp, 8
cmp edx, ebp
je short loc_4f6863
lea ecx, [edx + 030h]
jmp short loc_4f6866
loc_4f6863:
add ecx, 4
loc_4f6866:
mov edx, dword ptr [esp + 0Ch]
mov edi, dword ptr [ecx]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push esi
push eax
lea ecx, [esp + 048h]
push edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 014h]
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], 03DCCCCCDh
mov dword ptr [esp + 02Ch], 040000000h
push eax
jmp near ptr loc_4f748a
loc_4f68ca:
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 077h]
movsx eax, byte ptr [esi + 080h]
dec eax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f68f9
dec eax
jne short loc_4f6907
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b44]
jmp short loc_4f6903
loc_4f68f9:
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b3c]
loc_4f6903:
fstp dword ptr [esp + 0Ch]
loc_4f6907:
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4F64AC
push esi
push 077h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je short loc_4f693e
mov edi, 028h
mov dword ptr [esp + 010h], 03F4CCCCDh
jmp short loc_4f6948
loc_4f693e:
xor edi, edi
mov dword ptr [esp + 010h], 03F70A3D7h
loc_4f6948:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_4f6957
lea eax, [ecx + 030h]
jmp short loc_4f695a
loc_4f6957:
add eax, 4
loc_4f695a:
mov ecx, dword ptr [esp + 0Ch]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 4], ecx
push 01Dh
push 2
lea ecx, [esp + 04Ch]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], 03D75C290h
mov dword ptr [esp + 02Ch], 03FC00000h
mov word ptr [esp + 06Ah], 020h
mov word ptr [esp + 070h], di
mov dword ptr [esp + 020h], 077h
jmp near ptr loc_4f7485
loc_4f69c6:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 079h]
movsx eax, byte ptr [esi + 080h]
dec eax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f69f4
dec eax
jne short loc_4f6a02
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b44]
jmp short loc_4f69fe
loc_4f69f4:
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b3c]
loc_4f69fe:
fstp dword ptr [esp + 0Ch]
loc_4f6a02:
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4F64AC
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_4f6a27
lea eax, [ecx + 030h]
jmp short loc_4f6a2a
loc_4f6a27:
add eax, 4
loc_4f6a2a:
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
fsub dword ptr ds:[unk_858ca0]
push ebp
push ebp
push ebp
push ebp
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
push 021h
push 2
lea ecx, [esp + 04Ch]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 014h]
push ecx
mov edi, 020h
mov ecx, offset AESoundManager
mov dword ptr [esp + 034h], 03F800000h
mov dword ptr [esp + 038h], 03D75C290h
mov dword ptr [esp + 030h], 03FC00000h
mov word ptr [esp + 06Eh], di
mov word ptr [esp + 074h], bp
mov dword ptr [esp + 024h], 079h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push 01Ch
push 014h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [ecx + 014h]
add esp, 8
cmp edx, ebp
je short loc_4f6ac7
lea ecx, [edx + 030h]
jmp short loc_4f6aca
loc_4f6ac7:
add ecx, 4
loc_4f6aca:
mov edx, dword ptr [esp + 0Ch]
push ebp
push ebp
push ebp
push ebp
mov ebp, dword ptr [ecx]
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 4], ebp
push eax
mov dword ptr [edx + 8], ecx
push 2
lea ecx, [esp + 04Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], 03D75C290h
mov dword ptr [esp + 02Ch], 03FC00000h
mov word ptr [esp + 06Ah], di
mov word ptr [esp + 070h], 037h
mov dword ptr [esp + 020h], 079h
jmp near ptr loc_4f7485
loc_4f6b35:
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 078h]
movsx eax, byte ptr [esi + 080h]
dec eax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_4f6b63
dec eax
jne short loc_4f6b71
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b44]
jmp short loc_4f6b6d
loc_4f6b63:
db 0D9h,044h,024h,0Ch ; fld dword ptr [esp + 0xc]
db 0D8h,025h ; fsub dword ptr [0x858b3c]
dd offset unk_858b3c
loc_4f6b6d:
db 0D9h,05Ch,024h,0Ch ; fstp dword ptr [esp + 0xc]
loc_4f6b71:
db 06Ah,02h ; push 2
db 06Ah,027h ; push 0x27
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,0Dh,09h,00h,00h ; je 0x4f7494
db 06Ah,031h ; push 0x31
db 06Ah,02Fh ; push 0x2f
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 08Bh,051h,014h ; mov edx, dword ptr [ecx + 0x14]
db 083h,0C4h,08h ; add esp, 8
db 03Bh,0D5h ; cmp edx, ebp
db 074h,05h ; je 0x4f6ba2
db 08Dh,04Ah,030h ; lea ecx, [edx + 0x30]
db 0EBh,03h ; jmp 0x4f6ba5
loc_4f6ba2:
db 083h,0C1h,04h ; add ecx, 4
loc_4f6ba5:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
db 08Bh,039h ; mov edi, dword ptr [ecx]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,03Ah ; mov dword ptr [edx], edi
db 08Bh,079h,04h ; mov edi, dword ptr [ecx + 4]
db 08Bh,049h,08h ; mov ecx, dword ptr [ecx + 8]
db 056h ; push esi
db 089h,07Ah,04h ; mov dword ptr [edx + 4], edi
db 050h ; push eax
db 089h,04Ah,08h ; mov dword ptr [edx + 8], ecx
db 06Ah,02h ; push 2
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 0C7h,044h,024h,030h,00h,00h,080h,03Fh ; mov dword ptr [esp + 0x30], 0x3f800000
db 0C7h,044h,024h,034h,090h,0C2h,075h,03Dh ; mov dword ptr [esp + 0x34], 0x3d75c290
db 0C7h,044h,024h,02Ch,00h,00h,0C0h,03Fh ; mov dword ptr [esp + 0x2c], 0x3fc00000
db 066h,0C7h,044h,024h,06Ah,020h,00h ; mov word ptr [esp + 0x6a], 0x20
db 066h,089h,06Ch,024h,070h ; mov word ptr [esp + 0x70], bp
db 0C7h,044h,024h,020h,079h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x79
db 0E9h,075h,08h,00h,00h ; jmp 0x4f7485
loc_4f6c10:
db 0A1h ; mov eax, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,048h,07Ah ; movsx ecx, byte ptr [eax + 0x7a]
db 0Fh,0BEh,086h,080h,00h,00h,00h ; movsx eax, byte ptr [esi + 0x80]
db 048h ; dec eax
db 089h,04Ch,024h,010h ; mov dword ptr [esp + 0x10], ecx
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 0D9h,05Ch,024h,0Ch ; fstp dword ptr [esp + 0xc]
db 074h,0Fh ; je 0x4f6c3e
db 048h ; dec eax
db 075h,01Ah ; jne 0x4f6c4c
db 0D9h,044h,024h,0Ch ; fld dword ptr [esp + 0xc]
db 0D8h,025h ; fsub dword ptr [0x858b44]
dd offset unk_858b44
db 0EBh,0Ah ; jmp 0x4f6c48
loc_4f6c3e:
db 0D9h,044h,024h,0Ch ; fld dword ptr [esp + 0xc]
db 0D8h,025h ; fsub dword ptr [0x858b3c]
dd offset unk_858b3c
loc_4f6c48:
db 0D9h,05Ch,024h,0Ch ; fstp dword ptr [esp + 0xc]
loc_4f6c4c:
db 06Ah,02h ; push 2
db 06Ah,027h ; push 0x27
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,032h,08h,00h,00h ; je 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f6c71
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f6c74
loc_4f6c71:
db 083h,0C0h,04h ; add eax, 4
loc_4f6c74:
db 0D9h,044h,024h,0Ch ; fld dword ptr [esp + 0xc]
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 0D8h,025h ; fsub dword ptr [0x858ca0]
dd offset unk_858ca0
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 083h,0ECh,010h ; sub esp, 0x10
db 08Bh,0D4h ; mov edx, esp
db 0D9h,05Ch,024h,0Ch ; fstp dword ptr [esp + 0xc]
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,01Fh ; push 0x1f
db 06Ah,02h ; push 2
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 051h ; push ecx
db 0BFh,020h,00h,00h,00h ; mov edi, 0x20
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0C7h,044h,024h,034h,00h,00h,080h,03Fh ; mov dword ptr [esp + 0x34], 0x3f800000
db 0C7h,044h,024h,038h,090h,0C2h,075h,03Dh ; mov dword ptr [esp + 0x38], 0x3d75c290
db 0C7h,044h,024h,030h,00h,00h,0C0h,03Fh ; mov dword ptr [esp + 0x30], 0x3fc00000
db 066h,089h,07Ch,024h,06Eh ; mov word ptr [esp + 0x6e], di
db 066h,089h,06Ch,024h,074h ; mov word ptr [esp + 0x74], bp
db 0C7h,044h,024h,024h,07Ah,00h,00h,00h ; mov dword ptr [esp + 0x24], 0x7a
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
db 06Ah,01Ch ; push 0x1c
db 06Ah,014h ; push 0x14
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 08Bh,051h,014h ; mov edx, dword ptr [ecx + 0x14]
db 083h,0C4h,08h ; add esp, 8
db 03Bh,0D5h ; cmp edx, ebp
db 074h,05h ; je 0x4f6d11
db 08Dh,04Ah,030h ; lea ecx, [edx + 0x30]
db 0EBh,03h ; jmp 0x4f6d14
loc_4f6d11:
db 083h,0C1h,04h ; add ecx, 4
loc_4f6d14:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
db 08Bh,029h ; mov ebp, dword ptr [ecx]
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,02Ah ; mov dword ptr [edx], ebp
db 08Bh,069h,04h ; mov ebp, dword ptr [ecx + 4]
db 08Bh,049h,08h ; mov ecx, dword ptr [ecx + 8]
db 056h ; push esi
db 089h,06Ah,04h ; mov dword ptr [edx + 4], ebp
db 050h ; push eax
db 089h,04Ah,08h ; mov dword ptr [edx + 8], ecx
db 06Ah,02h ; push 2
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 0C7h,044h,024h,030h,00h,00h,080h,03Fh ; mov dword ptr [esp + 0x30], 0x3f800000
db 0C7h,044h,024h,034h,090h,0C2h,075h,03Dh ; mov dword ptr [esp + 0x34], 0x3d75c290
db 0C7h,044h,024h,02Ch,00h,00h,0C0h,03Fh ; mov dword ptr [esp + 0x2c], 0x3fc00000
db 066h,089h,07Ch,024h,06Ah ; mov word ptr [esp + 0x6a], di
db 066h,0C7h,044h,024h,070h,019h,00h ; mov word ptr [esp + 0x70], 0x19
db 0C7h,044h,024h,020h,07Ah,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x7a
db 0E9h,06h,07h,00h,00h ; jmp 0x4f7485
loc_4f6d7f:
db 06Ah,05h ; push 5
db 068h,08Fh,00h,00h,00h ; push 0x8f
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,0FCh,06h,00h,00h ; je 0x4f7494
db 0A1h ; mov eax, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,048h,066h ; movsx ecx, byte ptr [eax + 0x66]
db 089h,04Ch,024h,010h ; mov dword ptr [esp + 0x10], ecx
db 056h ; push esi
db 06Ah,066h ; push 0x66
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,0D1h,06h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f6dd2
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f6dd5
loc_4f6dd2:
db 083h,0C0h,04h ; add eax, 4
loc_4f6dd5:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 08Bh,010h ; mov edx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0CCh ; mov ecx, esp
db 089h,011h ; mov dword ptr [ecx], edx
db 08Bh,050h,04h ; mov edx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,051h,04h ; mov dword ptr [ecx + 4], edx
db 06Ah,053h ; push 0x53
db 089h,041h,08h ; mov dword ptr [ecx + 8], eax
db 06Ah,05h ; push 5
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 051h ; push ecx
db 08Dh,04Ch,024h,018h ; lea ecx, [esp + 0x18]
db 0C7h,044h,024h,034h,0Ah,0D7h,063h,03Fh ; mov dword ptr [esp + 0x34], 0x3f63d70a
db 0C7h,044h,024h,038h,08Fh,0C2h,0F5h,03Ch ; mov dword ptr [esp + 0x38], 0x3cf5c28f
db 0C7h,044h,024h,030h,00h,00h,00h,040h ; mov dword ptr [esp + 0x30], 0x40000000
db 066h,0C7h,044h,024h,06Eh,080h,00h ; mov word ptr [esp + 0x6e], 0x80
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
db 0C7h,044h,024h,020h,066h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x66
db 0E9h,03Ch,06h,00h,00h ; jmp 0x4f7485
loc_4f6e49:
db 0A1h ; mov eax, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,048h,067h ; movsx ecx, byte ptr [eax + 0x67]
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 089h,04Ch,024h,010h ; mov dword ptr [esp + 0x10], ecx
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 0D9h,05Ch,024h,0Ch ; fstp dword ptr [esp + 0xc]
db 074h,05h ; je 0x4f6e6d
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f6e70
loc_4f6e6d:
db 083h,0C0h,04h ; add eax, 4
loc_4f6e70:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 08Bh,010h ; mov edx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0CCh ; mov ecx, esp
db 089h,011h ; mov dword ptr [ecx], edx
db 08Bh,050h,04h ; mov edx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,051h,04h ; mov dword ptr [ecx + 4], edx
db 06Ah,025h ; push 0x25
db 089h,041h,08h ; mov dword ptr [ecx + 8], eax
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,067h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x67
db 051h ; push ecx
db 0E9h,0BDh,05h,00h,00h ; jmp 0x4f748a
loc_4f6ecd:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,06Ch ; movsx eax, byte ptr [edx + 0x6c]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,06Ch ; push 0x6c
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D8h,05h ; fadd dword ptr [0x8cc1bc]
dd offset unk_8cc1bc
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,095h,05h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f6f0e
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f6f11
loc_4f6f0e:
db 083h,0C0h,04h ; add eax, 4
loc_4f6f11:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,01Fh ; push 0x1f
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,06Ch,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x6c
db 051h ; push ecx
db 0E9h,01Ch,05h,00h,00h ; jmp 0x4f748a
loc_4f6f6e:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,06Dh ; movsx eax, byte ptr [edx + 0x6d]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,06Dh ; push 0x6d
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D8h,05h ; fadd dword ptr [0xb6bac4]
dd offset unk_b6bac4
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,0F4h,04h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f6faf
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f6fb2
loc_4f6faf:
db 083h,0C0h,04h ; add eax, 4
loc_4f6fb2:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,02Ch ; push 0x2c
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 066h,0C7h,044h,024h,06Ah,020h,00h ; mov word ptr [esp + 0x6a], 0x20
db 066h,089h,06Ch,024h,070h ; mov word ptr [esp + 0x70], bp
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,06Dh,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x6d
db 051h ; push ecx
db 0E9h,06Fh,04h,00h,00h ; jmp 0x4f748a
loc_4f701b:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,06Eh ; movsx eax, byte ptr [edx + 0x6e]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,06Eh ; push 0x6e
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D8h,05h ; fadd dword ptr [0xb6bac0]
dd offset unk_b6bac0
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,047h,04h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f705c
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f705f
loc_4f705c:
db 083h,0C0h,04h ; add eax, 4
loc_4f705f:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,02Ch ; push 0x2c
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 066h,0C7h,044h,024h,06Ah,020h,00h ; mov word ptr [esp + 0x6a], 0x20
db 066h,089h,06Ch,024h,070h ; mov word ptr [esp + 0x70], bp
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,06Eh,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x6e
db 051h ; push ecx
db 0E9h,0C2h,03h,00h,00h ; jmp 0x4f748a
loc_4f70c8:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,06Bh ; movsx eax, byte ptr [edx + 0x6b]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,06Bh ; push 0x6b
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D8h,05h ; fadd dword ptr [0x8cc1b8]
dd offset unk_8cc1b8
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,09Ah,03h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f7109
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f710c
loc_4f7109:
db 083h,0C0h,04h ; add eax, 4
loc_4f710c:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,026h ; push 0x26
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,06Bh,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x6b
db 051h ; push ecx
db 0E9h,021h,03h,00h,00h ; jmp 0x4f748a
loc_4f7169:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,06Fh ; movsx eax, byte ptr [edx + 0x6f]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,06Fh ; push 0x6f
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D8h,05h ; fadd dword ptr [0x8cc1b4]
dd offset unk_8cc1b4
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,0F9h,02h,00h,00h ; jne 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f71aa
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f71ad
loc_4f71aa:
db 083h,0C0h,04h ; add eax, 4
loc_4f71ad:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,026h ; push 0x26
db 06Ah,013h ; push 0x13
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
db 0C7h,044h,024h,034h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x34], 0x3d4ccccd
db 0C7h,044h,024h,02Ch,00h,00h,00h,040h ; mov dword ptr [esp + 0x2c], 0x40000000
db 0C7h,044h,024h,020h,06Fh,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x6f
db 051h ; push ecx
db 0E9h,080h,02h,00h,00h ; jmp 0x4f748a
loc_4f720a:
db 08Bh,015h ; mov edx, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,042h,073h ; movsx eax, byte ptr [edx + 0x73]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 056h ; push esi
db 06Ah,073h ; push 0x73
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,05Eh,02h,00h,00h ; jne 0x4f7494
db 06Ah,028h ; push 0x28
db 06Ah,045h ; push 0x45
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,048h,02h,00h,00h ; je 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f725b
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f725e
loc_4f725b:
db 083h,0C0h,04h ; add eax, 4
loc_4f725e:
db 08Bh,04Ch,024h,0Ch ; mov ecx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 051h ; push ecx
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0D4h ; mov edx, esp
db 089h,0Ah ; mov dword ptr [edx], ecx
db 08Bh,048h,04h ; mov ecx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,04Ah,04h ; mov dword ptr [edx + 4], ecx
db 06Ah,04h ; push 4
db 06Ah,028h ; push 0x28
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
db 089h,042h,08h ; mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 051h ; push ecx
db 08Dh,04Ch,024h,018h ; lea ecx, [esp + 0x18]
db 0C7h,044h,024h,038h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x38], 0x3d4ccccd
db 0C7h,044h,024h,030h,00h,00h,00h,040h ; mov dword ptr [esp + 0x30], 0x40000000
db 066h,0C7h,044h,024h,06Eh,080h,00h ; mov word ptr [esp + 0x6e], 0x80
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
db 0C7h,044h,024h,020h,073h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x73
db 0E9h,0BBh,01h,00h,00h ; jmp 0x4f7485
loc_4f72ca:
db 0A1h ; mov eax, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,048h,071h ; movsx ecx, byte ptr [eax + 0x71]
db 089h,04Ch,024h,010h ; mov dword ptr [esp + 0x10], ecx
db 056h ; push esi
db 06Ah,071h ; push 0x71
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,09Fh,01h,00h,00h ; jne 0x4f7494
db 056h ; push esi
db 06Ah,072h ; push 0x72
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,089h,01h,00h,00h ; jne 0x4f7494
db 06Ah,05h ; push 5
db 068h,08Fh,00h,00h,00h ; push 0x8f
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,070h,01h,00h,00h ; je 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f7333
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f7336
loc_4f7333:
db 083h,0C0h,04h ; add eax, 4
loc_4f7336:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 08Bh,010h ; mov edx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0CCh ; mov ecx, esp
db 089h,011h ; mov dword ptr [ecx], edx
db 08Bh,050h,04h ; mov edx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,051h,04h ; mov dword ptr [ecx + 4], edx
db 06Ah,046h ; push 0x46
db 089h,041h,08h ; mov dword ptr [ecx + 8], eax
db 06Ah,05h ; push 5
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 051h ; push ecx
db 08Dh,04Ch,024h,018h ; lea ecx, [esp + 0x18]
db 0C7h,044h,024h,034h,029h,05Ch,0Fh,03Fh ; mov dword ptr [esp + 0x34], 0x3f0f5c29
db 0C7h,044h,024h,038h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x38], 0x3d4ccccd
db 0C7h,044h,024h,030h,00h,00h,00h,040h ; mov dword ptr [esp + 0x30], 0x40000000
db 066h,0C7h,044h,024h,06Eh,080h,00h ; mov word ptr [esp + 0x6e], 0x80
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
db 0C7h,044h,024h,020h,071h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x71
db 0E9h,0DBh,00h,00h,00h ; jmp 0x4f7485
loc_4f73aa:
db 0A1h ; mov eax, dword ptr [0xbd00f8]
dd offset _ZN14CAEAudioEntity20m_pAudioEventVolumesE
db 0Fh,0BEh,048h,072h ; movsx ecx, byte ptr [eax + 0x72]
db 089h,04Ch,024h,010h ; mov dword ptr [esp + 0x10], ecx
db 056h ; push esi
db 06Ah,071h ; push 0x71
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,0BFh,00h,00h,00h ; jne 0x4f7494
db 056h ; push esi
db 06Ah,072h ; push 0x72
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
db 066h,085h,0C0h ; test ax, ax
db 0Fh,085h,0A9h,00h,00h,00h ; jne 0x4f7494
db 06Ah,05h ; push 5
db 068h,08Fh,00h,00h,00h ; push 0x8f
db 0B9h ; mov ecx, 0xb5f8b8
dd offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
db 084h,0C0h ; test al, al
db 0Fh,084h,090h,00h,00h,00h ; je 0x4f7494
db 08Bh,046h,04h ; mov eax, dword ptr [esi + 4]
db 08Bh,048h,014h ; mov ecx, dword ptr [eax + 0x14]
db 03Bh,0CDh ; cmp ecx, ebp
db 074h,05h ; je 0x4f7413
db 08Dh,041h,030h ; lea eax, [ecx + 0x30]
db 0EBh,03h ; jmp 0x4f7416
loc_4f7413:
db 083h,0C0h,04h ; add eax, 4
loc_4f7416:
db 08Bh,054h,024h,0Ch ; mov edx, dword ptr [esp + 0xc]
push ebp
push ebp
push ebp
db 055h ; push ebp
push 03F800000h
push 03F800000h
db 068h,00h,00h,080h,03Fh ; push 0x3f800000
db 052h ; push edx
db 08Bh,010h ; mov edx, dword ptr [eax]
db 083h,0ECh,0Ch ; sub esp, 0xc
db 08Bh,0CCh ; mov ecx, esp
db 089h,011h ; mov dword ptr [ecx], edx
db 08Bh,050h,04h ; mov edx, dword ptr [eax + 4]
db 08Bh,040h,08h ; mov eax, dword ptr [eax + 8]
db 056h ; push esi
db 089h,051h,04h ; mov dword ptr [ecx + 4], edx
db 06Ah,046h ; push 0x46
db 089h,041h,08h ; mov dword ptr [ecx + 8], eax
db 06Ah,05h ; push 5
db 08Dh,04Ch,024h,04Ch ; lea ecx, [esp + 0x4c]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
db 08Bh,04Eh,04h ; mov ecx, dword ptr [esi + 4]
db 051h ; push ecx
db 08Dh,04Ch,024h,018h ; lea ecx, [esp + 0x18]
db 0C7h,044h,024h,034h,00h,00h,00h,03Fh ; mov dword ptr [esp + 0x34], 0x3f000000
db 0C7h,044h,024h,038h,0CDh,0CCh,04Ch,03Dh ; mov dword ptr [esp + 0x38], 0x3d4ccccd
db 0C7h,044h,024h,030h,00h,00h,00h,040h ; mov dword ptr [esp + 0x30], 0x40000000
db 066h,0C7h,044h,024h,06Eh,080h,00h ; mov word ptr [esp + 0x6e], 0x80
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
db 0C7h,044h,024h,020h,072h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0x72
loc_4f7485:
db 08Dh,054h,024h,014h ; lea edx, [esp + 0x14]
db 052h ; push edx
loc_4f748a:
db 0B9h ; mov ecx, 0xb62cb0
dd offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
def_4F64AC:
db 0C7h,084h,024h,090h,00h,00h,00h,0FFh,0FFh,0FFh,0FFh ; mov dword ptr [esp + 0x90], 0xffffffff
loc_4f749f:
db 08Dh,04Ch,024h,014h ; lea ecx, [esp + 0x14]
call near ptr _ZN8CAESoundD2Ev
db 08Bh,08Ch,024h,088h,00h,00h,00h ; mov ecx, dword ptr [esp + 0x88]
db 05Fh ; pop edi
db 05Eh ; pop esi
db 064h,089h,0Dh,00h,00h,00h,00h ; mov dword ptr fs:[0], ecx
db 05Dh ; pop ebp
db 081h,0C4h,088h,00h,00h,00h ; add esp, 0x88
db 0C2h,08h,00h ; ret 8
db 08Bh,0FFh ; mov edi, edi
jpt_4F64AC:
dd offset loc_4f64b3
dd offset loc_4f654d
dd offset loc_4f65ac
dd offset loc_4f65fa
dd offset loc_4f6644
dd offset loc_4f66b1
dd offset loc_4f6802
dd offset loc_4f6d7f
dd offset loc_4f6e49
dd offset loc_4f70c8
dd offset loc_4f6ecd
dd offset loc_4f6f6e
dd offset loc_4f701b
dd offset loc_4f7169
dd offset loc_4f72ca
dd offset loc_4f73aa
dd offset loc_4f720a
dd offset loc_4f68ca
dd offset loc_4f6b35
dd offset loc_4f69c6
dd offset loc_4f6c10
dd offset def_4F64AC
loc_4f751c:
db 00h,00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,02h,03h,04h,015h
db 015h,015h,015h,015h,015h,05h,06h,015h,07h,08h,015h,015h,015h,09h,0Ah,0Bh
db 0Ch,0Dh,015h,0Eh,0Fh,010h,015h,015h,015h,011h,012h,013h,014h,08Dh,049h,00h
jpt_4F64BF:
dd offset loc_4f64cd
dd offset loc_4f64d4
dd offset def_4F64BF
dd offset loc_4f64db
dd offset loc_4f64c6
jpt_4F6559:
dd offset loc_4f6567
dd offset loc_4f656e
dd offset def_4F6559
dd offset loc_4f6575
dd offset loc_4f6560
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
