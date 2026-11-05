.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern AudioEngine:byte
extern CVector__Magnitude:near
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAEAudioUtility18ResolveProbabilityEf:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEff:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorP10CPlaceable:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b3c:byte
extern unk_858c20:byte
extern unk_858c80:byte
extern unk_858ccc:byte
extern unk_859028:byte
extern unk_8595f0:byte
extern unk_85a784:byte
extern unk_85ba50:byte
extern unk_85f0f8:byte
extern unk_862e14:byte
extern unk_862e18:byte
extern unk_8cc29c:byte
public _ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff
public loc_503d63
public loc_503dbe
public loc_503dd1
public loc_503de5
public loc_503def
public loc_503e0b
public loc_503e0e
public loc_503e75
public loc_503e7c
public loc_503e87
public loc_503e9f
public loc_503ea2
public loc_503f09
public loc_503f10
public loc_503f1b
public loc_503fc2
public loc_503fe9
public loc_504058
public loc_504064
public loc_504068
public loc_5040f1
public loc_5040f8
public loc_504103
public loc_504168
public loc_50416f
public loc_50417a
public loc_504196
public loc_504199
public loc_504200
public loc_504207
public loc_504212
public loc_50422e
public loc_504231
public loc_504298
public loc_50429f
public loc_5042aa
public loc_5042f7
public loc_504303
public loc_504368
public loc_504370
public loc_5043cb
public loc_5043d2
public loc_5043f8
public loc_504400
public loc_504461
.text segment byte public use32 'CODE'
_ZN20CAEWeaponAudioEntity13PlayGunSoundsEP9CPhysicalsssssifff:
sub esp, 028h
push ebx
push ebp
push esi
push edi
push 5
mov esi, ecx
push 08Fh
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 018h], 03F800000h
mov dword ptr [esp + 028h], 0BF800000h
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 03F800000h
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_503d63
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne near ptr loc_504461
push 5
push 08Fh
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 028h
loc_503d63:
mov ecx, dword ptr [esi + 098h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 019h
cmp eax, ecx
jb near ptr loc_504461
mov edi, dword ptr [esp + 054h]
cmp edi, 095h
mov dword ptr [esi + 098h], eax
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + edi*1]
mov dword ptr [esp + 054h], eax
fild dword ptr [esp + 054h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 054h]
jne short loc_503dd1
movsx eax, byte ptr [esi + 07Eh]
inc eax
and eax, 080000001h
mov dword ptr [esp + 010h], 03FCCCCCDh
jns short loc_503dbe
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_503dbe:
fld dword ptr [esp + 05Ch]
movsx ecx, al
mov byte ptr [esi + 07Eh], al
fmul dword ptr [ecx*4 + unk_8cc29c]
jmp short loc_503de5
loc_503dd1:
cmp edi, 098h
jne short loc_503def
fld dword ptr [esp + 05Ch]
mov dword ptr [esp + 010h], 03FE66666h
loc_503de5:
fmul dword ptr ds:[unk_862e18]
fstp dword ptr [esp + 05Ch]
loc_503def:
cmp word ptr [esp + 040h], -1
mov ebp, dword ptr [esp + 03Ch]
je near ptr loc_503e87
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_503e0b
add eax, 030h
jmp short loc_503e0e
loc_503e0b:
lea eax, [ebp + 4]
loc_503e0e:
mov edx, dword ptr [esp + 05Ch]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_85ba50]
push 0
push 0
push 084h
push 0
push 03F800000h
push edx
push ecx
mov ecx, dword ptr [esp + 070h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 06Ch]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
cmp edi, 096h
je short loc_503e75
cmp edi, 098h
jne short loc_503e7c
loc_503e75:
mov dword ptr [esi + 014h], 6
loc_503e7c:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503e87:
cmp word ptr [esp + 044h], -1
je near ptr loc_503f1b
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_503e9f
add eax, 030h
jmp short loc_503ea2
loc_503e9f:
lea eax, [ebp + 4]
loc_503ea2:
mov edx, dword ptr [esp + 05Ch]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c20]
push 0
push 0
push 084h
push 0
push 03F800000h
push edx
push ecx
mov ecx, dword ptr [esp + 070h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 070h]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push ebp
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
cmp edi, 096h
je short loc_503f09
cmp edi, 098h
jne short loc_503f10
loc_503f09:
mov dword ptr [esi + 014h], 6
loc_503f10:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_503f1b:
cmp edi, 095h
je near ptr loc_504058
cmp edi, 098h
je near ptr loc_504058
lea edx, [esp + 014h]
push ebp
push edx
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorP10CPlaceable
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
add esp, 8
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_8595f0]
fdivp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
fld dword ptr ds:[unk_858c80]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 040h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jp short loc_503fc2
mov eax, dword ptr [esp + 040h]
fstp st(0)
fld dword ptr [esp + 054h]
push eax
fsub dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 048h]
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fadd dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
add esp, 4
fstp dword ptr [esp + 040h]
jmp near ptr loc_504064
loc_503fc2:
fmul dword ptr ds:[unk_858ccc]
fld dword ptr [esp + 040h]
fcomp st(1)
fnstsw ax
test ah, 1
jne short loc_503fe9
mov edx, dword ptr [esp + 054h]
fstp st(0)
mov dword ptr [esp + 040h], 0C2C80000h
mov dword ptr [esp + 044h], edx
jmp short loc_504068
loc_503fe9:
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fsubr st(0), st(1)
push eax
fxch st(1)
fsub dword ptr [esp + 048h]
fdivp st(1), st(0)
fstp dword ptr [esp + 048h]
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_85a784]
add esp, 4
fldlg2
fxch st(1)
fyl2x
fst dword ptr [esp + 040h]
fmul dword ptr ds:[g_blendDist_]
faddp st(1), st(0)
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 040h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 044h]
fmul dword ptr ds:[unk_862e14]
fadd dword ptr ds:[unk_85a784]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 044h]
jmp short loc_504068
loc_504058:
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 040h], 0C2C80000h
loc_504064:
mov dword ptr [esp + 044h], ecx
loc_504068:
push 03CA3D70Ah
push 0BCA3D70Ah
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEff
fadd dword ptr ds:[fOne]
mov eax, dword ptr [esp + 050h]
add esp, 8
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
fmul dword ptr [esp + 05Ch]
fstp dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 05Ch]
je short loc_504103
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 040h]
fmul dword ptr ds:[unk_8595f0]
push 0
push 0
push 01005h
push 0
push 03F800000h
push ebp
push ecx
fstp dword ptr [esp]
push edx
mov edx, dword ptr [esp + 040h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 054h]
push esi
push eax
lea ebx, [esi + 8]
mov dword ptr [ecx + 8], edx
push 5
mov ecx, ebx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp edi, 096h
je short loc_5040f1
cmp edi, 098h
jne short loc_5040f8
loc_5040f1:
mov dword ptr [esi + 014h], 6
loc_5040f8:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504103:
mov eax, dword ptr [esp + 04Ch]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_50417a
fld dword ptr [esp + 010h]
push 0
fmul dword ptr ds:[unk_8595f0]
push 0
push 01005h
push 0
push 03F800000h
push ebp
push ecx
mov ecx, dword ptr [esp + 05Ch]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 060h]
push esi
push eax
lea ebx, [esi + 8]
mov dword ptr [edx + 8], ecx
push 5
mov ecx, ebx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp edi, 096h
je short loc_504168
cmp edi, 098h
jne short loc_50416f
loc_504168:
mov dword ptr [esi + 014h], 6
loc_50416f:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_50417a:
cmp word ptr [esp + 048h], -1
je near ptr loc_504212
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_504196
lea eax, [ecx + 030h]
jmp short loc_504199
loc_504196:
add eax, 4
loc_504199:
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 044h]
fmul dword ptr ds:[unk_8595f0]
push 0
push 0
push 084h
push 0
push 03F800000h
push ebp
push ecx
fstp dword ptr [esp]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 074h]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 03Ch]
push edx
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
cmp edi, 096h
je short loc_504200
cmp edi, 098h
jne short loc_504207
loc_504200:
mov dword ptr [esi + 014h], 6
loc_504207:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504212:
cmp word ptr [esp + 04Ch], -1
je near ptr loc_5042aa
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_50422e
lea eax, [ecx + 030h]
jmp short loc_504231
loc_50422e:
add eax, 4
loc_504231:
fld dword ptr [esp + 010h]
push 0
fmul dword ptr ds:[unk_8595f0]
push 0
push 084h
push 0
push 03F800000h
push ebp
push ecx
mov ecx, dword ptr [esp + 060h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 078h]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov edx, dword ptr [esp + 03Ch]
push edx
mov ecx, ebx
call near ptr _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
cmp edi, 096h
je short loc_504298
cmp edi, 098h
jne short loc_50429f
loc_504298:
mov dword ptr [esi + 014h], 6
loc_50429f:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_5042aa:
cmp word ptr [esp + 050h], -1
je near ptr loc_504461
cmp edi, 095h
je near ptr loc_504461
cmp edi, 098h
je near ptr loc_504461
push 03F000000h
call near ptr _ZN15CAEAudioUtility18ResolveProbabilityEf
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_85f0f8]
add esp, 4
test al, al
je short loc_5042f7
mov eax, dword ptr [esp + 060h]
fstp dword ptr [esp + 048h]
mov dword ptr [esp + 04Ch], eax
jmp short loc_504303
loc_5042f7:
mov ecx, dword ptr [esp + 060h]
fstp dword ptr [esp + 04Ch]
mov dword ptr [esp + 048h], ecx
loc_504303:
mov edx, dword ptr [esp + 03Ch]
push edx
lea eax, [esp + 018h]
push eax
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorP10CPlaceable
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859028]
add esp, 8
lea ecx, [esp + 014h]
fstp dword ptr [esp + 03Ch]
call near ptr CVector__Magnitude
fdiv dword ptr [esp + 03Ch]
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
push ecx
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fld dword ptr [esp + 058h]
fsub dword ptr ds:[g_blendDist_]
add esp, 4
faddp st(1), st(0)
fst dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_504368
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 060h], edx
jmp short loc_504370
loc_504368:
mov dword ptr [esp + 060h], 0
loc_504370:
mov eax, dword ptr [esp + 048h]
mov ebp, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 060h]
push 0
push 0
push 01405h
push 0
push 03F800000h
push eax
mov eax, dword ptr [esp + 038h]
push ebp
push ecx
mov ecx, dword ptr [esp + 044h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 07Ch]
push esi
push ecx
lea ebx, [esi + 8]
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
cmp edi, 096h
jne short loc_5043cb
mov dword ptr [esi + 014h], 7
jmp short loc_5043d2
loc_5043cb:
mov dword ptr [esi + 014h], 1
loc_5043d2:
push ebx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5043f8
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 05Ch], edx
jmp short loc_504400
loc_5043f8:
mov dword ptr [esp + 05Ch], 0
loc_504400:
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 05Ch]
push 0
push 0
push 01405h
push 0
push 03F800000h
push eax
mov eax, dword ptr [esp + 044h]
push ebp
push ecx
mov ecx, dword ptr [esp + 050h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 07Ch]
push esi
push ecx
push 5
mov ecx, ebx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
xor edx, edx
cmp edi, 096h
setne dl
push ebx
mov ecx, offset AESoundManager
dec edx
and edx, 6
inc edx
mov dword ptr [esi + 014h], edx
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
loc_504461:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 028h
db 090h,090h,090h,090h,090h
.text ends
end
