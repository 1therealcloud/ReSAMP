.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEff:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundLE:byte
extern _ZN21CAEWeatherAudioEntity13m_sRainSoundRE:byte
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESoundD2Ev:near
extern _ZN8CWeather4RainE:byte
extern _eh_handler_5052f0:near
extern dummy_4F2CA0:near
extern fZero:byte
extern g_blendDist_:byte
extern sub_4f28a0:near
extern sub_4f29a0:near
extern sub_4f2cb0:near
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_859014:byte
extern unk_8595f0:byte
extern unk_859b60:byte
extern unk_8cc30c:byte
extern unk_8cc310:byte
extern unk_b6bba0:byte
extern unk_b6bc48:byte
public _ZN21CAEWeatherAudioEntity7ServiceEv
public loc_50546e
public loc_50547a
public loc_5054f5
public loc_505501
public loc_505584
public loc_505592
public loc_5055e1
public loc_505602
public loc_50562e
public loc_505634
public loc_50565a
public loc_505662
public loc_5056a0
public loc_5056bd
public loc_5056e3
public loc_5056ee
public loc_505762
public loc_5057ad
public loc_5057e9
public loc_5057f5
public loc_50584b
public loc_50586b
public loc_50587e
public loc_5058d9
public loc_50592b
public loc_50596b
public loc_505977
public loc_5059cd
.text segment byte public use32 'CODE'
_ZN21CAEWeatherAudioEntity7ServiceEv:
push -1
push offset _eh_handler_5052f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A8h
push ebx
push ebp
push esi
xor eax, eax
push edi
mov esi, ecx
mov dword ptr [esp + 020h], 0BF67EF9Eh
mov dword ptr [esp + 024h], 03ED89375h
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 038h], 0BF67EF9Eh
mov dword ptr [esp + 03Ch], 0BED89375h
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 014h], 03F67EF9Eh
mov dword ptr [esp + 018h], 03ED89375h
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 02Ch], 03F67EF9Eh
mov dword ptr [esp + 030h], 0BED89375h
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 04Ch], eax
cmp dword ptr ds:[_ZN5CGame8currAreaE], eax
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 028h]
mov dword ptr [esp + 0C0h], eax
jne near ptr loc_505592
push esi
mov edi, 3
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_50547a
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
push 0
je near ptr loc_50546e
mov ecx, dword ptr [esp + 024h]
push 0
push 01005h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2480000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
push esi
push 0
mov dword ptr [eax + 4], ebx
push 0
lea ecx, [esp + 07Ch]
mov dword ptr [eax + 8], ebp
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 044h]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 054h], edi
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push 032h
push 0
push 01025h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2480000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [eax + 4], edx
push 0
mov dword ptr [eax + 8], ecx
push 0
lea ecx, [esp + 07Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 044h]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 054h], edi
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp short loc_50547a
loc_50546e:
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_50547a:
push esi
push 4
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_505501
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
push 0
je short loc_5054f5
mov ecx, dword ptr [esp + 024h]
push 0
push 01005h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2480000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
push esi
push 01Dh
mov dword ptr [eax + 4], ebx
push 0
lea ecx, [esp + 07Ch]
mov dword ptr [eax + 8], ebp
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 044h]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 054h], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp short loc_505501
loc_5054f5:
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_505501:
push esi
push 5
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_505592
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_505584
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push 032h
push 0
push 01025h
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push 0C2480000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [eax + 4], edx
push 01Eh
mov dword ptr [eax + 8], ecx
push 0
lea ecx, [esp + 07Ch]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 044h]
push edx
mov ecx, offset AESoundManager
mov dword ptr [esp + 054h], 5
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
jmp short loc_505592
loc_505584:
push 0
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_505592:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_50562e
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne short loc_50562e
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne short loc_50562e
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_50562e
fld dword ptr ds:[unk_8cc30c]
fcomp dword ptr ds:[unk_859b60]
fnstsw ax
test ah, 041h
je short loc_5055e1
mov dword ptr ds:[unk_8cc30c], 0C2480000h
loc_5055e1:
fld dword ptr ds:[_ZN8CWeather4RainE]
fsub dword ptr ds:[unk_858cc4]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_505602
fstp st(0)
fld dword ptr ds:[fZero]
loc_505602:
fmul dword ptr ds:[unk_8595f0]
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
fldlg2
movsx ecx, byte ptr [eax + 08Fh]
fxch st(1)
mov dword ptr [esp + 010h], ecx
fyl2x
fild dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr ds:[g_blendDist_]
faddp st(1), st(0)
jmp short loc_505634
loc_50562e:
fld dword ptr ds:[unk_859014]
loc_505634:
fcom dword ptr ds:[unk_8cc30c]
fnstsw ax
test ah, 5
jp short loc_5056bd
fld dword ptr ds:[unk_8cc30c]
fsub dword ptr ds:[unk_858b8c]
fcom st(1)
fnstsw ax
test ah, 041h
je near ptr loc_5056e3
loc_50565a:
fstp st(0)
fst dword ptr ds:[unk_8cc30c]
loc_505662:
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 044h
jp short loc_5056ee
fld dword ptr ds:[unk_8cc30c]
fcomp dword ptr ds:[unk_859b60]
fnstsw ax
test ah, 041h
jp short loc_5056ee
cmp word ptr ds:[unk_b6bba0], 0
mov dword ptr ds:[unk_8cc30c], 0C2C80000h
je short loc_5056a0
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_5056a0:
cmp word ptr ds:[unk_b6bc48], 0
je near ptr loc_5059cd
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
call near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
jmp near ptr loc_5059cd
loc_5056bd:
fcom dword ptr ds:[unk_8cc30c]
fnstsw ax
test ah, 041h
jne short loc_505662
fld dword ptr ds:[unk_8cc30c]
fadd dword ptr ds:[unk_858b8c]
fcom st(1)
fnstsw ax
test ah, 5
jp near ptr loc_50565a
loc_5056e3:
fstp dword ptr ds:[unk_8cc30c]
jmp near ptr loc_505662
loc_5056ee:
cmp word ptr ds:[unk_b6bba0], 0
jne short loc_505762
push 6
push 069h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_50586b
push 0
push 0
push 015Eh
push 041h
push esi
push 0
push 1
push 6
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
call near ptr sub_4f28a0
mov edx, dword ptr ds:[unk_8cc30c]
mov ecx, dword ptr [esp + 020h]
push 023h
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ebx
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
mov dword ptr [eax + 8], ebp
call near ptr sub_4f2cb0
jmp near ptr loc_50584b
loc_505762:
mov edx, dword ptr ds:[unk_8cc30c]
mov ecx, dword ptr [esp + 020h]
push 03F800000h
push edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ebx
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
mov dword ptr [eax + 8], ebp
call near ptr sub_4f29a0
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundLE
call near ptr dummy_4F2CA0
test al, al
je near ptr loc_50584b
mov edi, dword ptr ds:[unk_8cc310]
inc edi
cmp di, 0Bh
jle short loc_5057ad
mov edi, 2
loc_5057ad:
push 040C00000h
push 0C0C00000h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEff
fld dword ptr ds:[unk_8cc30c]
fsub dword ptr ds:[unk_858b48]
push 03F000000h
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 0Ch
test al, al
je short loc_5057e9
mov eax, dword ptr [esp + 020h]
mov ecx, ebx
mov edx, ebp
jmp short loc_5057f5
loc_5057e9:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
loc_5057f5:
mov ebx, dword ptr [esp + 010h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ebx
sub esp, 0Ch
mov ebx, esp
push esi
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
push edi
push 6
lea ecx, [esp + 07Ch]
mov dword ptr [ebx + 8], edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea edx, [esp + 044h]
push edx
mov ecx, offset AESoundManager
mov word ptr [esp + 09Eh], 3
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov word ptr ds:[unk_8cc310], di
loc_50584b:
cmp word ptr ds:[unk_b6bc48], 0
jne near ptr loc_5058d9
push 6
push 069h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_50587e
loc_50586b:
push 6
push 069h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
jmp near ptr loc_5059cd
loc_50587e:
push 032h
push 032h
push 015Eh
push 041h
push esi
push 1
push 0
push 6
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
call near ptr sub_4f28a0
mov eax, dword ptr ds:[unk_8cc30c]
mov edx, dword ptr [esp + 014h]
push 023h
push 03F800000h
push 03F800000h
push 03F800000h
push eax
mov eax, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
call near ptr sub_4f2cb0
jmp near ptr loc_5059cd
loc_5058d9:
mov eax, dword ptr ds:[unk_8cc30c]
mov edx, dword ptr [esp + 014h]
push 03F800000h
push eax
mov eax, dword ptr [esp + 020h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
call near ptr sub_4f29a0
mov ecx, offset _ZN21CAEWeatherAudioEntity13m_sRainSoundRE
call near ptr dummy_4F2CA0
test al, al
je near ptr loc_5059cd
mov edi, dword ptr ds:[unk_8cc310]
inc edi
cmp di, 0Bh
jle short loc_50592b
mov edi, 2
loc_50592b:
push 040C00000h
push 0C0C00000h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEff
fld dword ptr ds:[unk_8cc30c]
fsub dword ptr ds:[unk_858b48]
push 03F000000h
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
add esp, 0Ch
test al, al
je short loc_50596b
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
jmp short loc_505977
loc_50596b:
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
loc_505977:
mov ebx, dword ptr [esp + 010h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push ebx
sub esp, 0Ch
mov ebx, esp
push esi
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
push edi
push 6
lea ecx, [esp + 07Ch]
mov dword ptr [ebx + 8], edx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
lea eax, [esp + 044h]
push eax
mov ecx, offset AESoundManager
mov word ptr [esp + 09Eh], 3
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov word ptr ds:[unk_8cc310], di
loc_5059cd:
lea ecx, [esp + 044h]
mov dword ptr [esp + 0C0h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 0B8h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0B4h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
