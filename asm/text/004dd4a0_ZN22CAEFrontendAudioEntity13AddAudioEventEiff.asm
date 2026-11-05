.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4dd4a0:near
extern sub_4d8ef0:near
extern sub_4ef520:near
extern sub_4f28a0:near
extern sub_4f2cb0:near
public _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
public loc_4dd5db
public loc_4dd676
public loc_4dd712
public loc_4dd7f0
public loc_4dd88e
public loc_4dd928
public loc_4dd96c
public loc_4dd9ea
public loc_4dda89
public loc_4ddb40
public loc_4ddbf7
public loc_4ddc39
public loc_4ddc4f
public loc_4ddd27
public loc_4dde08
public loc_4dde81
public loc_4ddebf
public loc_4ddeee
public loc_4ddeff
public loc_4ddf69
public loc_4de010
public loc_4de0bc
public loc_4de0fa
public loc_4de129
public loc_4de135
public loc_4de14b
public loc_4de1ab
public loc_4de1b0
public loc_4de1d8
public loc_4de26d
public loc_4de370
public loc_4de381
public loc_4de414
public loc_4de480
public loc_4de4af
public loc_4de4cc
public loc_4de53d
public loc_4de5ae
public loc_4de62a
public loc_4de6a6
public loc_4de79d
public loc_4de833
public loc_4de878
public loc_4de90e
public loc_4de90f
public loc_4de953
public loc_4de9ed
public loc_4dea87
public loc_4dea8f
public loc_4deb29
public loc_4dec64
public loc_4dec67
public def_4DD5D4
public jpt_4DD5D4
public loc_4ded2c
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity13AddAudioEventEiff:
push -1
push offset _eh_handler_4dd4a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0D4h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov esi, ecx
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 014h], 0BF800000h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 0D8h], 0BDCCCCCDh
mov dword ptr [esp + 0DCh], 0BF800000h
mov dword ptr [esp + 0E0h], 0
mov dword ptr [esp + 0B4h], 0BDCCCCCDh
mov dword ptr [esp + 0B8h], 03F800000h
mov dword ptr [esp + 0BCh], 0
mov dword ptr [esp + 0CCh], 03DCCCCCDh
mov dword ptr [esp + 0D0h], 0BF800000h
mov dword ptr [esp + 0D4h], 0
mov dword ptr [esp + 0C0h], 03DCCCCCDh
mov dword ptr [esp + 0C4h], 03F800000h
mov dword ptr [esp + 0C8h], 0
mov dword ptr [esp + 040h], ebx
mov eax, dword ptr [esp + 0F4h]
cmp eax, 065h
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + eax*1]
mov dword ptr [esp + 0ACh], edx
mov dword ptr [esp + 0ECh], ebx
fild dword ptr [esp + 0ACh]
fadd dword ptr [esp + 0F8h]
fstp dword ptr [esp + 010h]
db 0Fh,087h,0A4h,016h,00h,00h ; ja 0x4dec71
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4ded2c]
dd offset loc_4ded2c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4deca0]
dd offset jpt_4DD5D4
loc_4dd5db:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
push esi
mov dword ptr [ecx + 4], eax
push 019h
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov edi, 0151Bh
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
push esi
push 01Ah
jmp near ptr loc_4de90e
loc_4dd676:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [eax + 4], edx
push 0Eh
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
mov edi, 0151Bh
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
push esi
push 0Fh
push ebx
jmp near ptr loc_4dd928
loc_4dd712:
push 1
push 03Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 6
push 1
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
mov edi, 0151Bh
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
push esi
mov dword ptr [eax + 4], edx
push 7
mov dword ptr [eax + 8], ecx
push 1
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dd7f0:
push 1
push 03Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
push esi
mov dword ptr [ecx + 4], eax
push ebx
mov dword ptr [ecx + 8], edx
push 1
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov edi, 0151Bh
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
push esi
push 1
push 1
jmp near ptr loc_4de90f
loc_4dd88e:
push 1
push 03Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [eax + 4], edx
push 4
mov dword ptr [eax + 8], ecx
push 1
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
mov edi, 0111Bh
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
push esi
push 5
push 1
loc_4dd928:
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dd96c:
push 1
push 03Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
push esi
mov dword ptr [eax + 4], edx
push 8
mov dword ptr [eax + 8], ecx
push 1
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], 011Bh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dd9ea:
push 1
push 03Ch
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
push esi
mov dword ptr [ecx + 4], eax
push 2
mov dword ptr [ecx + 8], edx
push 1
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov edi, 0151Bh
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
push esi
push 3
push 1
jmp near ptr loc_4de90f
loc_4dda89:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esi + 084h]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, 5
cmp eax, ecx
jb near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [esi + 084h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 01Bh
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
mov edi, 0111Bh
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
push esi
push 01Ch
jmp near ptr loc_4de833
loc_4ddb40:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esi + 084h]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, 5
cmp eax, ecx
jb near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [esi + 084h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 010h
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
mov edi, 0111Bh
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
push esi
push 011h
jmp near ptr loc_4de833
loc_4ddbf7:
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 4
test al, al
je short loc_4ddc39
mov dword ptr [esp + 0B0h], 03F983809h
mov dword ptr [esp + 0ACh], 03F800000h
jmp short loc_4ddc4f
loc_4ddc39:
mov dword ptr [esp + 0B0h], 03F800000h
mov dword ptr [esp + 0ACh], 03F983809h
loc_4ddc4f:
mov ecx, dword ptr [esp + 0B0h]
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push 0
push 0
push 0
push 0
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 030h]
push 03F800000h
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 01Ch
push 5
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 038h]
push ecx
mov ebp, 0110Fh
mov ebx, 010h
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], bp
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 020h]
push 0
push 0
push 0
push 0
push 03F800000h
push edx
mov edx, dword ptr [esp + 03Ch]
push 03F800000h
push edi
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
push esi
mov dword ptr [eax + 4], edx
push 01Ch
mov dword ptr [eax + 8], ecx
push 5
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 038h]
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], bp
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 090h], eax
jmp near ptr def_4DD5D4
loc_4ddd27:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esi + 084h]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, 5
cmp eax, ecx
jb near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F574BC7h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [esi + 084h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 01Bh
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 038h]
push ecx
mov edi, 0111Bh
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F574BC7h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
push esi
mov dword ptr [edx + 4], ecx
push 01Ch
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dde08:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
push esi
mov dword ptr [eax + 4], edx
push 9
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 038h]
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], 011Bh
mov dword ptr [esp + 05Ch], 03D70D845h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dde81:
xor eax, eax
mov ax, word ptr [esi + 082h]
push 02Ah
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esi + 08Ch]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, 5
cmp eax, ecx
jb near ptr def_4DD5D4
cmp word ptr [esi + 080h], 0Ah
jle short loc_4ddeff
loc_4ddebf:
push 02Ah
mov ecx, offset AESoundManager
call near ptr sub_4ef520
test ax, ax
jne near ptr def_4DD5D4
inc word ptr [esi + 082h]
cmp word ptr [esi + 082h], 01Fh
jle short loc_4ddeee
mov word ptr [esi + 082h], 01Ch
loc_4ddeee:
xor edx, edx
mov dx, word ptr [esi + 082h]
push 02Ah
push edx
jmp near ptr loc_4de135
loc_4ddeff:
mov edx, dword ptr [esp + 0D8h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
mov dword ptr [esi + 08Ch], eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 0FCh]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 010Ch]
push esi
mov dword ptr [ecx + 4], eax
push 2
push ebx
mov dword ptr [ecx + 8], edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
push eax
push 02Ah
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 038h]
mov dword ptr [esp + 044h], 01Bh
push eax
jmp near ptr loc_4de1b0
loc_4ddf69:
xor ecx, ecx
mov cx, word ptr [esi + 082h]
push 02Ah
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esi + 08Ch]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add edx, 5
cmp eax, edx
jb near ptr def_4DD5D4
cmp word ptr [esi + 080h], 0Ah
jg near ptr loc_4de0fa
mov ecx, dword ptr [esp + 010h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 0D8h]
sub esp, 0Ch
mov dword ptr [esi + 08Ch], eax
mov eax, dword ptr [esp + 0E0h]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0E8h]
push esi
mov dword ptr [edx + 4], ecx
push 2
push ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
push eax
push 02Ah
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 044h], 01Ch
jmp near ptr loc_4de1ab
loc_4de010:
xor edx, edx
mov dx, word ptr [esi + 082h]
push 02Ah
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esi + 08Ch]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add ecx, 5
cmp eax, ecx
jb near ptr def_4DD5D4
cmp word ptr [esi + 080h], 0Ah
jg near ptr loc_4ddebf
mov edx, dword ptr [esp + 0CCh]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
mov dword ptr [esi + 08Ch], eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 0F0h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0100h]
push esi
mov dword ptr [ecx + 4], eax
push 2
push ebx
mov dword ptr [ecx + 8], edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
push eax
push 02Ah
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 038h]
mov dword ptr [esp + 044h], 01Dh
push eax
jmp near ptr loc_4de1b0
loc_4de0bc:
xor ecx, ecx
mov cx, word ptr [esi + 082h]
push 02Ah
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esi + 08Ch]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add edx, 5
cmp eax, edx
jb near ptr def_4DD5D4
cmp word ptr [esi + 080h], 0Ah
jle short loc_4de14b
loc_4de0fa:
mov ecx, offset AESoundManager
push 02Ah
call near ptr sub_4ef520
test ax, ax
jne near ptr def_4DD5D4
inc word ptr [esi + 082h]
cmp word ptr [esi + 082h], 01Fh
jle short loc_4de129
mov word ptr [esi + 082h], 01Ch
loc_4de129:
xor eax, eax
mov ax, word ptr [esi + 082h]
push 02Ah
push eax
loc_4de135:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
mov word ptr [esi + 080h], bx
jmp near ptr def_4DD5D4
loc_4de14b:
mov ecx, dword ptr [esp + 010h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 0E4h]
sub esp, 0Ch
mov dword ptr [esi + 08Ch], eax
mov eax, dword ptr [esp + 0ECh]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0F4h]
push esi
mov dword ptr [edx + 4], ecx
push 2
push ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
push eax
push 02Ah
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov dword ptr [esp + 044h], 01Eh
loc_4de1ab:
lea ecx, [esp + 038h]
push ecx
loc_4de1b0:
mov ecx, offset AESoundManager
mov dword ptr [esp + 05Ch], 03D000000h
mov word ptr [esp + 092h], 7
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
inc word ptr [esi + 080h]
jmp near ptr def_4DD5D4
loc_4de1d8:
mov al, byte ptr [esi + 07Ch]
test al, al
jne near ptr def_4DD5D4
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
push esi
mov dword ptr [eax + 4], edx
push 8
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], 011Fh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
cmp eax, ebx
setne cl
mov dword ptr [esi + 098h], eax
mov byte ptr [esi + 07Ch], cl
jmp near ptr def_4DD5D4
loc_4de26d:
push esi
mov ebx, 021h
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_4de370
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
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
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 4
push 0
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
mov ebp, 0110Fh
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], bp
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edi
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
push esi
mov dword ptr [eax + 4], edx
push 5
mov dword ptr [eax + 8], ecx
push 0
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], bp
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_4de370:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 094h], ecx
jmp near ptr def_4DD5D4
loc_4de381:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4de414
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4de414
cmp word ptr [esi + 0124h], bx
jne near ptr def_4DD5D4
push -1
push -1
push 028Ah
push 0C8h
push esi
push 1
push 2
lea edi, [esi + 09Ch]
push ebx
mov ecx, edi
call near ptr sub_4f28a0
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push 014Bh
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 044h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr sub_4f2cb0
jmp near ptr def_4DD5D4
loc_4de414:
cmp word ptr [esi + 01CCh], bx
jne near ptr def_4DD5D4
push -1
push -1
push 028Ah
push 0C8h
push esi
push 1
push 2
lea edi, [esi + 0144h]
push ebx
mov ecx, edi
call near ptr sub_4f28a0
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push 015Bh
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 044h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr sub_4f2cb0
jmp near ptr def_4DD5D4
loc_4de480:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4de4af
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4de4af
cmp word ptr [esi + 0124h], bx
je near ptr def_4DD5D4
lea ecx, [esi + 09Ch]
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
jmp near ptr def_4DD5D4
loc_4de4af:
cmp word ptr [esi + 01CCh], bx
je near ptr def_4DD5D4
lea ecx, [esi + 0144h]
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
jmp near ptr def_4DD5D4
loc_4de4cc:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
push esi
mov dword ptr [eax + 4], edx
push 017h
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 038h]
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], 011Bh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de53d:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F641206h
push 03F800000h
push eax
mov eax, dword ptr [esp + 050h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
push esi
mov dword ptr [ecx + 4], eax
push 017h
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], 011Bh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de5ae:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 050h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
push esi
mov dword ptr [edx + 4], ecx
push 0Ah
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], 3
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de62a:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push eax
mov eax, dword ptr [esp + 050h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
push esi
mov dword ptr [ecx + 4], eax
push 0Bh
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], 3
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de6a6:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov edx, dword ptr [esi + 088h]
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add edx, 5
cmp eax, edx
jb near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov dword ptr [esi + 088h], eax
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [eax + 4], edx
push 012h
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
mov edi, 0151Bh
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 054h]
push esi
mov dword ptr [ecx + 4], eax
push 013h
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de79d:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 4], ecx
push 6
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
mov edi, 0151Bh
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
push esi
push 7
loc_4de833:
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 058h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de878:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
push esi
mov dword ptr [ecx + 4], eax
push 0Ch
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov edi, 0151Bh
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
push esi
push 0Dh
loc_4de90e:
push ebx
loc_4de90f:
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], di
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de953:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
push esi
push 065h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4DD5D4
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push eax
mov eax, dword ptr [esp + 050h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
push esi
mov dword ptr [ecx + 4], eax
push 0Dh
mov dword ptr [ecx + 8], edx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], 0101h
mov dword ptr [esp + 048h], 065h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4de9ed:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
push esi
push 02Fh
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4DD5D4
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
push esi
mov dword ptr [eax + 4], edx
push 3
mov dword ptr [eax + 8], ecx
push ebx
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 0FCh]
lea eax, [esp + 038h]
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 092h], 0103h
mov dword ptr [esp + 048h], 02Fh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4dea87:
push esi
push 02Fh
jmp near ptr loc_4dec67
loc_4dea8f:
push ebx
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DD5D4
push esi
push 031h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4DD5D4
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 02Ch]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 050h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
push esi
mov dword ptr [edx + 4], ecx
push 018h
push ebx
lea ecx, [esp + 070h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 0FCh]
lea edx, [esp + 038h]
mov dword ptr [esp + 054h], ecx
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 092h], 0103h
mov dword ptr [esp + 048h], 031h
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp near ptr def_4DD5D4
loc_4deb29:
movsx ax, byte ptr [esi + 07Dh]
push 2
mov ecx, offset AEAudioHardware
shl eax, 1
push eax
push 052h
call near ptr sub_4d8ef0
test al, al
je near ptr def_4DD5D4
movsx cx, byte ptr [esi + 07Dh]
push 5
lea edx, [ecx + ecx*1 + 1]
push edx
push 052h
mov ecx, offset AEAudioHardware
call near ptr sub_4d8ef0
test al, al
je near ptr def_4DD5D4
push esi
mov ebx, 032h
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr def_4DD5D4
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
movsx dx, byte ptr [esi + 07Dh]
push esi
mov dword ptr [eax + 8], ecx
lea ecx, [esp + 068h]
shl edx, 1
push edx
push 2
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov edi, 0111Bh
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
movsx cx, byte ptr [esi + 07Dh]
mov dword ptr [edx + 8], eax
push esi
lea edx, [ecx + ecx*1 + 1]
push edx
push 5
lea ecx, [esp + 070h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov eax, dword ptr [esp + 0FCh]
lea ecx, [esp + 038h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 058h], eax
mov word ptr [esp + 092h], di
mov dword ptr [esp + 048h], ebx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp short def_4DD5D4
loc_4dec64:
push esi
push 032h
loc_4dec67:
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
def_4DD5D4:
lea ecx, [esp + 038h]
mov dword ptr [esp + 0ECh], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0E4h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0E0h
ret 0Ch
jpt_4DD5D4:
dd offset loc_4dd5db
dd offset loc_4dd712
dd offset loc_4dd7f0
dd offset loc_4dd88e
dd offset loc_4dd9ea
dd offset loc_4dd96c
dd offset loc_4dda89
dd offset loc_4ddb40
dd offset loc_4dd676
dd offset loc_4de6a6
dd offset loc_4ddd27
dd offset loc_4ddbf7
dd offset loc_4dde81
dd offset loc_4ddf69
dd offset loc_4de010
dd offset loc_4de0bc
dd offset loc_4de1d8
dd offset loc_4de26d
dd offset loc_4de381
dd offset loc_4de480
dd offset loc_4de4af
dd offset loc_4de4cc
dd offset loc_4de53d
dd offset loc_4de5ae
dd offset loc_4de62a
dd offset loc_4de79d
dd offset loc_4de878
dd offset loc_4dde08
dd offset loc_4de9ed
dd offset loc_4dea87
dd offset loc_4dea8f
dd offset loc_4deb29
dd offset loc_4dec64
dd offset loc_4de953
dd offset def_4DD5D4
loc_4ded2c:
db 00h,01h,02h,03h,04h,05h,06h,07h,07h,07h,07h,08h,09h,09h,0Ah,0Ah
db 0Bh,0Ah,06h,06h,06h,022h,022h,022h,022h,022h,022h,0Ch,0Dh,0Eh,0Fh,010h
db 08h,011h,012h,013h,014h,015h,016h,022h,06h,017h,018h,09h,019h,01Ah,01Bh,01Ch
db 01Dh,01Eh,01Fh,020h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h
db 022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h
db 022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h
db 022h,022h,022h,022h,022h,021h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
