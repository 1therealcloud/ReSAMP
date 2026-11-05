.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern AudioEngine:byte
extern CPlaceable__SetPositionVector:near
extern CVector__Magnitude:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z15FindPlayerCoorsi:near
extern _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN26CAEGlobalWeaponAudioEntity18PickAmbientGunFireERiR11eWeaponTypeS0_:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound9StopSoundEv:near
extern _ZN8CAESoundD2Ev:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _eh_handler_4df210:near
extern _max:near
extern random:near
extern randomf:near
extern unk_858b8c:byte
extern unk_85f114:byte
extern unk_8ae5b8:byte
extern unk_8ae5bc:byte
extern unk_8ae5c0:byte
extern unk_8ae5c4:byte
extern unk_8ae5c8:byte
extern unk_8ae5cc:byte
extern unk_8ae5d0:byte
extern unk_8ae5d4:byte
extern unk_8ae5d8:byte
extern unk_8ae5dc:byte
extern unk_8ae5e0:byte
extern unk_8ae5e4:byte
extern unk_8ae5e8:byte
extern unk_8ae5ec:byte
extern unk_b612f0:byte
extern unk_b612f4:byte
extern unk_b612f8:byte
extern unk_b612fc:byte
extern unk_b61318:byte
extern unk_b6131c:byte
extern unk_b61320:byte
extern unk_b61324:byte
extern unk_b61328:byte
extern unk_b6132c:byte
extern unk_b61330:byte
extern unk_b61334:byte
extern unk_b61338:byte
extern unk_b6133c:byte
extern unk_b61340:byte
extern unk_b61344:byte
extern unk_b61348:byte
extern unk_b6134c:byte
extern unk_b61350:byte
extern unk_b61354:byte
extern unk_b61358:byte
extern unk_b6135c:byte
extern unk_b61360:byte
extern unk_b61364:byte
extern unk_b61368:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c812fc:byte
public _ZN26CAEGlobalWeaponAudioEntity21ServiceAmbientGunFireEv
public loc_4df252
public loc_4df258
public loc_4df28f
public loc_4df2bd
public loc_4df2e7
public loc_4df311
public loc_4df33b
public loc_4df350
public loc_4df37e
public loc_4df383
public loc_4df3c2
public loc_4df3c5
public loc_4df3e3
public loc_4df3e6
public loc_4df409
public loc_4df416
public loc_4df44f
public loc_4df497
public loc_4df49c
public loc_4df579
public loc_4df587
public loc_4df58c
public loc_4df764
public loc_4df7ab
public loc_4df7ae
public loc_4df7e4
public loc_4df7f9
public loc_4df85d
public loc_4df875
public loc_4df87f
public loc_4df88c
public loc_4df89b
public loc_4df8b9
public loc_4df8c8
public loc_4df981
public loc_4df9a4
public loc_4df9d1
public loc_4df9df
public loc_4df9e4
public loc_4dfa2d
public loc_4dfa2f
public loc_4dfa34
public loc_4dfa3f
public loc_4dfa49
public def_4DF349
public jpt_4DF349
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntity21ServiceAmbientGunFireEv:
push -1
mov eax, dword ptr fs:[0]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push offset _eh_handler_4df210
push eax
mov eax, dword ptr ds:[unk_b61368]
mov dword ptr fs:[0], esp
sub esp, 0A8h
test al, 1
push ebx
push ebp
push esi
push edi
mov esi, ecx
jne short loc_4df252
or eax, 1
mov ecx, edx
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b61364], ecx
jmp short loc_4df258
loc_4df252:
mov ecx, dword ptr ds:[unk_b61364]
loc_4df258:
xor ebp, ebp
mov dword ptr [esp + 028h], ebp
test al, 2
mov dword ptr [esp + 0C0h], ebp
jne short loc_4df28f
or eax, 2
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b61358], 0C527B000h
mov dword ptr ds:[unk_b6135c], 044B4A000h
mov dword ptr ds:[unk_b61360], 042140000h
loc_4df28f:
mov ebx, 4
db 084h,0C3h ; test bl, al
jne short loc_4df2bd
or eax, ebx
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b6134c], 0C527B000h
mov dword ptr ds:[unk_b61350], 044E18000h
mov dword ptr ds:[unk_b61354], 0428A0000h
loc_4df2bd:
test al, 8
jne short loc_4df2e7
or eax, 8
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b61340], 04501B4CDh
mov dword ptr ds:[unk_b61344], 044F0BCCDh
mov dword ptr ds:[unk_b61348], 041500000h
loc_4df2e7:
test al, 010h
jne short loc_4df311
or eax, 010h
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b61334], 045025CCDh
mov dword ptr ds:[unk_b61338], 044EE3000h
mov dword ptr ds:[unk_b6133c], 04134CCCDh
loc_4df311:
test al, 020h
jne short loc_4df33b
or eax, 020h
mov dword ptr ds:[unk_b61368], eax
mov dword ptr ds:[unk_b61328], 04502B800h
mov dword ptr ds:[unk_b6132c], 044EC1CCDh
mov dword ptr ds:[unk_b61330], 04131999Ah
loc_4df33b:
mov eax, dword ptr ds:[unk_b61324]
cmp eax, 5
db 0Fh,087h,06h,07h,00h,00h ; ja 0x4dfa4f
db 0FFh,024h,085h,07Ch,0FAh,04Dh,00h ; jmp dword ptr [eax*4 + 0x4dfa7c]
loc_4df350:
mov ax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
db 066h,03Dh,01h,00h ; cmp ax, 1
jne near ptr loc_4df44f
test dword ptr ds:[_ZN6CTimer14m_FrameCounterE], 03FFh
jne near ptr def_4DF349
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebp
je short loc_4df37e
add eax, 030h
jmp short loc_4df383
loc_4df37e:
mov eax, offset unk_b6f02c
loc_4df383:
mov ecx, dword ptr [esi + 0A0h]
push eax
call near ptr CPlaceable__SetPositionVector
push 040C90FDBh
push ebp
call near ptr randomf
fstp dword ptr [esp + 024h]
push 042A00000h
push 042200000h
call near ptr randomf
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [eax + 014h]
add esp, 010h
cmp ecx, ebp
je short loc_4df3c2
lea eax, [ecx + 030h]
jmp short loc_4df3c5
loc_4df3c2:
add eax, 4
loc_4df3c5:
fld dword ptr [esp + 01Ch]
fcos
fmul st(0), st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_4df3e3
lea eax, [ecx + 030h]
jmp short loc_4df3e6
loc_4df3e3:
add eax, 4
loc_4df3e6:
fld dword ptr [esp + 01Ch]
fsin
fmul st(0), st(1)
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
fstp st(0)
lea edx, [ecx + 030h]
jne short loc_4df409
lea edx, [eax + 4]
loc_4df409:
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
lea edi, [ecx + 030h]
jne short loc_4df416
lea edi, [eax + 4]
loc_4df416:
mov eax, dword ptr [edx + 8]
push 041A00000h
push eax
call near ptr _max
fstp dword ptr [edi + 8]
add esp, 8
push offset unk_b61320
push offset unk_b6131c
push offset unk_b61318
mov ecx, esi
mov dword ptr ds:[unk_b61324], 1
call near ptr _ZN26CAEGlobalWeaponAudioEntity18PickAmbientGunFireERiR11eWeaponTypeS0_
jmp near ptr def_4DF349
loc_4df44f:
db 066h,03Dh,03h,00h ; cmp ax, 3
je near ptr loc_4df579
cmp ax, bx
je near ptr def_4DF349
fld dword ptr ds:[unk_c812fc]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne near ptr def_4DF349
test dword ptr ds:[_ZN6CTimer14m_FrameCounterE], 03FFh
jne near ptr def_4DF349
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebp
je short loc_4df497
add eax, 030h
jmp short loc_4df49c
loc_4df497:
mov eax, offset unk_b6f02c
loc_4df49c:
push offset unk_b61358
push eax
lea ecx, [esp + 09Ch]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8ae5ec]
fnstsw ax
test ah, 5
jp near ptr def_4DF349
push ebp
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DF349
cmp dword ptr ds:[unk_b612fc], ebp
jne near ptr def_4DF349
mov edx, dword ptr ds:[unk_8ae5e8]
mov ecx, dword ptr ds:[unk_b61358]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr ds:[unk_b6135c]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr ds:[unk_b61360]
push esi
mov dword ptr [eax + 4], edx
push 0Dh
mov dword ptr [eax + 8], ecx
push 011h
lea ecx, [esp + 058h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr ds:[unk_8ae5e4]
mov eax, dword ptr ds:[unk_8ae5e0]
lea ecx, [esp + 020h]
push ecx
mov ecx, offset AESoundManager
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 03Ch], eax
mov word ptr [esp + 07Ah], bx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b612fc], eax
mov dword ptr ds:[unk_b61364], edx
mov dword ptr ds:[unk_b61324], 2
jmp near ptr def_4DF349
loc_4df579:
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebp
je short loc_4df587
add eax, 030h
jmp short loc_4df58c
loc_4df587:
mov eax, offset unk_b6f02c
loc_4df58c:
push offset unk_b61334
push eax
lea eax, [esp + 0B4h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8ae5dc]
fnstsw ax
test ah, 5
jp near ptr def_4DF349
push 2
push 027h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DF349
cmp dword ptr ds:[unk_b612f0], ebp
jne near ptr def_4DF349
cmp dword ptr ds:[unk_b612f4], ebp
jne near ptr def_4DF349
cmp dword ptr ds:[unk_b612f8], ebp
jne near ptr def_4DF349
mov ecx, dword ptr ds:[unk_8ae5d8]
mov eax, dword ptr ds:[unk_b61340]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr ds:[unk_b61344]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr ds:[unk_b61348]
push esi
mov dword ptr [edx + 4], ecx
push 3
push 2
lea ecx, [esp + 058h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr ds:[unk_8ae5d4]
mov edx, dword ptr ds:[unk_8ae5d0]
lea eax, [esp + 020h]
mov dword ptr [esp + 03Ch], ecx
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 03Ch], edx
mov word ptr [esp + 07Ah], bx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr ds:[unk_8ae5d8]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr ds:[unk_b61338]
sub esp, 0Ch
mov edx, esp
mov dword ptr ds:[unk_b612f0], eax
mov eax, dword ptr ds:[unk_b61334]
mov dword ptr [edx], eax
mov eax, dword ptr ds:[unk_b6133c]
push esi
mov dword ptr [edx + 4], ecx
push 3
push 2
lea ecx, [esp + 058h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
fld dword ptr ds:[unk_8ae5cc]
mov ecx, dword ptr ds:[unk_8ae5d0]
fadd dword ptr ds:[unk_8ae5d4]
lea edx, [esp + 020h]
mov dword ptr [esp + 038h], ecx
push edx
fstp dword ptr [esp + 040h]
mov ecx, offset AESoundManager
mov word ptr [esp + 07Ah], bx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov edx, dword ptr ds:[unk_b61328]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
mov dword ptr ds:[unk_b612f4], eax
mov eax, dword ptr ds:[unk_8ae5d8]
push 03F800000h
push eax
mov eax, dword ptr ds:[unk_b6132c]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[unk_b61330]
mov dword ptr [ecx + 4], eax
push esi
push 3
mov dword ptr [ecx + 8], edx
push 2
lea ecx, [esp + 058h]
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
fld dword ptr ds:[unk_8ae5d4]
fsub dword ptr ds:[unk_8ae5cc]
mov eax, dword ptr ds:[unk_8ae5d0]
lea ecx, [esp + 020h]
push ecx
mov ecx, offset AESoundManager
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 03Ch], eax
mov word ptr [esp + 07Ah], bx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr ds:[unk_b612f8], eax
mov dword ptr ds:[unk_b61324], 5
jmp near ptr def_4DF349
loc_4df764:
mov eax, dword ptr ds:[unk_b61320]
add eax, ecx
cmp eax, edx
ja near ptr def_4DF349
lea ecx, [esp + 0A0h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [esi + 0A0h]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edi + 014h]
add esp, 8
cmp eax, ebp
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
je short loc_4df7ab
add eax, 030h
jmp short loc_4df7ae
loc_4df7ab:
lea eax, [edi + 4]
loc_4df7ae:
fld dword ptr [esp + 010h]
lea ecx, [esp + 010h]
fsub dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_85f114]
fnstsw ax
test ah, 041h
jp short loc_4df7f9
loc_4df7e4:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b61324], ebp
mov dword ptr ds:[unk_b61364], eax
jmp near ptr def_4DF349
loc_4df7f9:
mov al, byte ptr [edi + 036h]
and al, 0FEh
or al, 6
mov byte ptr [edi + 036h], al
mov ecx, dword ptr [esi + 0A0h]
mov edx, dword ptr ds:[unk_b6131c]
push ecx
push edx
push 091h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
dec dword ptr ds:[unk_b61318]
jne short loc_4df85d
push 064h
push ebp
call near ptr random
add esp, 8
cmp eax, 028h
jge short loc_4df7e4
push offset unk_b61320
push offset unk_b6131c
push offset unk_b61318
mov ecx, esi
call near ptr _ZN26CAEGlobalWeaponAudioEntity18PickAmbientGunFireERiR11eWeaponTypeS0_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b61364], eax
jmp near ptr def_4DF349
loc_4df85d:
mov eax, dword ptr ds:[unk_b6131c]
cmp eax, 016h
je short loc_4df875
cmp eax, 01Eh
jne short loc_4df88c
push 01C2h
push 05Ah
jmp short loc_4df87f
loc_4df875:
push 04B0h
push 01F4h
loc_4df87f:
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
mov dword ptr ds:[unk_b61320], eax
loc_4df88c:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b61364], eax
jmp near ptr def_4DF349
loc_4df89b:
mov eax, dword ptr ds:[unk_8ae5c8]
add eax, ecx
cmp edx, eax
jbe near ptr loc_4df9a4
mov ecx, dword ptr ds:[unk_b612fc]
cmp ecx, ebp
je short loc_4df8b9
call near ptr _ZN8CAESound9StopSoundEv
loc_4df8b9:
mov dword ptr ds:[unk_b61324], 3
jmp near ptr def_4DF349
loc_4df8c8:
mov eax, dword ptr ds:[unk_8ae5c4]
add eax, ecx
cmp edx, eax
jbe near ptr def_4DF349
push ebp
push 03Bh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr def_4DF349
cmp dword ptr ds:[unk_b612fc], ebp
jne near ptr def_4DF349
mov ecx, dword ptr ds:[unk_8ae5e8]
mov eax, dword ptr ds:[unk_b6134c]
push ebp
push ebp
push ebp
push ebp
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr ds:[unk_b61350]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr ds:[unk_b61354]
push esi
mov dword ptr [edx + 4], ecx
push 0Dh
push 011h
lea ecx, [esp + 058h]
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr ds:[unk_8ae5c0]
mov edx, dword ptr ds:[unk_8ae5e0]
lea eax, [esp + 020h]
mov dword ptr [esp + 03Ch], ecx
push eax
mov ecx, offset AESoundManager
mov dword ptr [esp + 03Ch], edx
mov word ptr [esp + 07Ah], bx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b612fc], eax
mov dword ptr ds:[unk_b61364], ecx
mov dword ptr ds:[unk_b61324], ebx
jmp near ptr def_4DF349
loc_4df981:
mov eax, dword ptr ds:[unk_8ae5c8]
add eax, ecx
cmp edx, eax
jbe short loc_4df9a4
mov ecx, dword ptr ds:[unk_b612fc]
cmp ecx, ebp
je near ptr loc_4dfa49
call near ptr _ZN8CAESound9StopSoundEv
jmp near ptr loc_4dfa49
loc_4df9a4:
mov eax, dword ptr ds:[unk_8ae5bc]
add eax, ecx
cmp edx, eax
jbe near ptr def_4DF349
mov eax, dword ptr ds:[unk_b612fc]
cmp eax, ebp
je near ptr def_4DF349
fld dword ptr [eax + 014h]
fsub dword ptr ds:[unk_8ae5b8]
fstp dword ptr [eax + 014h]
jmp near ptr def_4DF349
loc_4df9d1:
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebp
je short loc_4df9df
add eax, 030h
jmp short loc_4df9e4
loc_4df9df:
mov eax, offset unk_b6f02c
loc_4df9e4:
cmp word ptr ds:[_ZN8CWeather13WeatherRegionE], 3
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_b6133c]
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_b61338]
fld dword ptr [eax]
fsub dword ptr ds:[unk_b61334]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
jne short loc_4dfa2d
fcomp dword ptr ds:[unk_8ae5dc]
fnstsw ax
test ah, 041h
jne short def_4DF349
jmp short loc_4dfa2f
loc_4dfa2d:
fstp st(0)
loc_4dfa2f:
mov esi, offset unk_b612f0
loc_4dfa34:
mov ecx, dword ptr [esi]
cmp ecx, ebp
je short loc_4dfa3f
call near ptr _ZN8CAESound9StopSoundEv
loc_4dfa3f:
add esi, ebx
cmp esi, offset unk_b612fc
jl short loc_4dfa34
loc_4dfa49:
mov dword ptr ds:[unk_b61324], ebp
def_4DF349:
lea ecx, [esp + 020h]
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
jpt_4DF349:
dd offset loc_4df350
db 064h,0F7h,04Dh,00h,09Bh,0F8h,04Dh,00h,0C8h,0F8h,04Dh,00h,081h,0F9h,04Dh,00h
db 0D1h,0F9h,04Dh,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
