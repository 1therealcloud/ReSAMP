.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__DrawWeaponAmmo:near
extern CHud__PrintArmourForPlayer:near
extern CHud__PrintBreathForPlayer:near
extern CHud__PrintHealthForPlayer:near
extern EnableClock:byte
extern HudColour:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN4CHud14DrawWeaponIconEP4CPediif:near
extern _ZN4CHud20GetYPosBasedOnHealthEhfa:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern __ftol2:near
extern a02d02d:byte
extern a07d:byte
extern a08d:byte
extern fZero:byte
extern g_blendDist_:byte
extern sniperZoomValue:byte
extern sprintf:near
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858cdc:byte
extern unk_858f14:byte
extern unk_858f8c:byte
extern unk_85950c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859948:byte
extern unk_859aa4:byte
extern unk_862d38:byte
extern unk_86503c:byte
extern unk_86535c:byte
extern unk_866b78:byte
extern unk_866c4c:byte
extern unk_866c78:byte
extern unk_866c7c:byte
extern unk_866c80:byte
extern unk_866c84:byte
extern unk_866c88:byte
extern unk_866c9c:byte
extern unk_866ca0:byte
extern unk_866ca4:byte
extern unk_866ca8:byte
extern unk_866cac:byte
extern unk_b7ce54:byte
extern unk_b7ce7c:byte
extern unk_b7cf28:byte
extern unk_baa3fc:byte
extern unk_baa404:byte
extern unk_baa408:byte
extern unk_baa40c:byte
extern unk_baa410:byte
extern unk_baa424:byte
extern unk_baa428:byte
extern unk_baa42c:byte
extern unk_baa430:byte
extern unk_baa434:byte
extern unk_baa438:byte
extern unk_baa43c:byte
extern unk_baa440:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud14DrawPlayerInfoEv
public loc_58ec30
public loc_58ec8d
public loc_58ecd4
public loc_58ecd6
public loc_58ece6
public loc_58ed20
public loc_58ed40
public loc_58ed59
public loc_58ed64
public loc_58edb8
public loc_58edf2
public loc_58ee12
public loc_58ee2b
public loc_58ef15
public loc_58efe6
public loc_58f024
public loc_58f053
public loc_58f05f
public loc_58f09e
public loc_58f0b8
public loc_58f0be
public loc_58f0d1
public loc_58f0d7
public loc_58f13f
public loc_58f1b5
public loc_58f210
public loc_58f257
public loc_58f25b
public loc_58f26d
public loc_58f26f
public loc_58f27f
public loc_58f2bb
public loc_58f2e3
public loc_58f2fc
public loc_58f32e
public loc_58f343
public loc_58f34e
public loc_58f3aa
public loc_58f3ae
public loc_58f3c0
public loc_58f3fc
public loc_58f424
public loc_58f43d
public loc_58f466
public loc_58f47b
public loc_58f4c6
public loc_58f4d3
public loc_58f508
public loc_58f513
public loc_58f618
public loc_58f61a
public loc_58f678
public loc_58f6c1
public loc_58f6c3
public loc_58f6d3
public loc_58f70d
public loc_58f711
public loc_58f723
public loc_58f74b
public loc_58f768
public loc_58f791
public loc_58f7a6
public loc_58f7c1
public loc_58f81f
public loc_58f859
public loc_58f85d
public loc_58f86f
public loc_58f897
public loc_58f8b0
public loc_58f8d9
public loc_58f8ee
public loc_58f9b9
public loc_58fac6
.text segment byte public use32 'CODE'
_ZN4CHud14DrawPlayerInfoEv:
sub esp, 01A0h
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
cmp dword ptr ds:[EnableClock], 1
mov dword ptr [esp + 8], ecx
jne near ptr loc_58ec30
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866cac]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont15SetProportionalEh
push 3
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 01Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
movzx eax, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
movzx ecx, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
push eax
push ecx
lea edx, [esp + 01Ch]
push offset a02d02d
push edx
call near ptr sprintf
lea eax, [esp + 0ECh]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 01Ch
push 4
lea edx, [esp + 010h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17044]
fild dword ptr ds:[unk_c17048]
add esp, 4
lea ecx, [esp + 0D8h]
push ecx
fmul dword ptr ds:[unk_859524]
sub esp, 8
fmul dword ptr ds:[unk_858f8c]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[unk_85950c]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
loc_58ec30:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov dword ptr [esp + 0Ch], eax
imul eax, eax, 0190h
push ebx
mov ebx, dword ptr ds:[unk_baa43c]
push ebp
mov ebp, dword ptr [eax + unk_b7ce7c]
cmp ebp, dword ptr ds:[unk_baa440]
push esi
mov esi, dword ptr ds:[unk_baa434]
push edi
mov edi, dword ptr ds:[unk_baa438]
mov dword ptr [esp + 010h], ebx
je near ptr loc_58ed64
mov eax, esi
sub eax, 0
je short loc_58ecd4
dec eax
je short loc_58ecd6
sub eax, 2
je short loc_58ecd6
test esi, esi
je near ptr loc_58ed59
cmp esi, 5
je near ptr loc_58ed59
loc_58ec8d:
mov eax, esi
dec eax
je near ptr loc_58ed20
dec eax
je short loc_58ece6
dec eax
jne near ptr loc_58ed40
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58ed40
xor edi, edi
xor esi, esi
jmp short loc_58ed40
loc_58ecd4:
xor edi, edi
loc_58ecd6:
mov ebx, 5
mov esi, 2
mov dword ptr [esp + 010h], ebx
jmp short loc_58ec8d
loc_58ece6:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58ed40
mov edi, 03E8h
mov esi, 1
jmp short loc_58ed40
loc_58ed20:
fild dword ptr [esp + 010h]
mov edi, 03E8h
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58ed40
mov esi, 3
mov edi, 0BB8h
loc_58ed40:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58ed59:
mov dword ptr ds:[unk_baa440], ebp
jmp near ptr loc_58ee2b
loc_58ed64:
test esi, esi
je near ptr loc_58ee2b
cmp esi, 5
je near ptr loc_58ee2b
mov eax, esi
dec eax
je short loc_58edf2
dec eax
je short loc_58edb8
dec eax
jne near ptr loc_58ee12
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58ee12
xor edi, edi
xor esi, esi
jmp short loc_58ee12
loc_58edb8:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58ee12
mov edi, 03E8h
mov esi, 1
jmp short loc_58ee12
loc_58edf2:
fild dword ptr [esp + 010h]
mov edi, 03E8h
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58ee12
mov esi, 3
mov edi, 0BB8h
loc_58ee12:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58ee2b:
test esi, esi
mov dword ptr ds:[unk_baa434], esi
mov dword ptr ds:[unk_baa43c], ebx
mov dword ptr ds:[unk_baa438], edi
je near ptr loc_58f1b5
fild dword ptr ds:[unk_c17044]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push 0Ah
fstp dword ptr [esp + 014h]
push ecx
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866ca8]
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_86535c]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
push eax
mov eax, dword ptr [esp + 030h]
push eax
call near ptr CHud__PrintHealthForPlayer
mov eax, dword ptr ds:[unk_b7cf28]
add esp, 018h
test eax, eax
je short loc_58ef15
fild dword ptr ds:[unk_c17044]
push 0Ch
push 0Ch
push ecx
fstp dword ptr [esp + 01Ch]
xor ecx, ecx
fild dword ptr ds:[unk_c17048]
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866ca4]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_86535c]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
push eax
push 1
call near ptr CHud__PrintHealthForPlayer
add esp, 018h
loc_58ef15:
fild dword ptr ds:[unk_c17044]
mov bl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
xor edx, edx
mov dl, bl
fstp dword ptr [esp + 010h]
push 3
fild dword ptr ds:[unk_c17048]
push ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_862d38]
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_866b78]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
push eax
movzx eax, bl
push eax
call near ptr CHud__PrintArmourForPlayer
mov eax, dword ptr ds:[unk_b7cf28]
add esp, 018h
test eax, eax
je short loc_58efe6
fild dword ptr ds:[unk_c17044]
push 0Ch
push 0Ch
push ecx
fstp dword ptr [esp + 01Ch]
xor ecx, ecx
fild dword ptr ds:[unk_c17048]
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866ca0]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_866b78]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
push eax
push 1
call near ptr CHud__PrintArmourForPlayer
add esp, 018h
loc_58efe6:
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 047Ch]
xor bl, bl
mov byte ptr [esp + 017h], bl
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
mov edi, 0100h
jne short loc_58f053
test dword ptr [esi + 046Ch], edi
je short loc_58f024
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_58f024
test dword ptr [eax + 040h], edi
je short loc_58f024
test byte ptr [eax + 042Bh], 040h
jne short loc_58f053
loc_58f024:
mov esi, dword ptr [esi + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [esi + 044h]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_58f05f
mov edx, dword ptr ds:[unk_baa3fc]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 01F4h
cmp edx, eax
jbe short loc_58f05f
loc_58f053:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov bl, 1
mov dword ptr ds:[unk_baa3fc], eax
loc_58f05f:
mov ecx, dword ptr ds:[unk_b7cf28]
test ecx, ecx
je short loc_58f0d7
mov ecx, dword ptr [ecx + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_58f0b8
mov ecx, dword ptr ds:[unk_b7cf28]
test dword ptr [ecx + 046Ch], edi
je short loc_58f09e
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je short loc_58f09e
test dword ptr [eax + 040h], edi
je short loc_58f09e
test byte ptr [eax + 042Bh], 040h
jne short loc_58f0be
loc_58f09e:
mov esi, dword ptr [ecx + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [esi + 044h]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_58f0d1
loc_58f0b8:
mov ecx, dword ptr ds:[unk_b7cf28]
loc_58f0be:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [esp + 017h], 1
mov dword ptr ds:[unk_baa3fc], edx
jmp short loc_58f0d7
loc_58f0d1:
mov ecx, dword ptr ds:[unk_b7cf28]
loc_58f0d7:
test bl, bl
je short loc_58f13f
fild dword ptr ds:[unk_c17044]
mov bl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
xor eax, eax
mov al, bl
fstp dword ptr [esp + 010h]
push 6
fild dword ptr ds:[unk_c17048]
push ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_86503c]
fstp dword ptr [esp]
push eax
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_866b78]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
movzx ecx, bl
push eax
push ecx
call near ptr CHud__PrintBreathForPlayer
mov ecx, dword ptr ds:[unk_b7cf28]
add esp, 018h
loc_58f13f:
mov al, byte ptr [esp + 017h]
test al, al
je short loc_58f1b5
test ecx, ecx
je short loc_58f1b5
fild dword ptr ds:[unk_c17044]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push 0Ch
fstp dword ptr [esp + 014h]
push 0Ch
fild dword ptr ds:[unk_c17048]
push ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c9c]
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_866b78]
fsubr dword ptr [esp + 020h]
call near ptr __ftol2
push eax
push 1
call near ptr CHud__PrintBreathForPlayer
add esp, 018h
loc_58f1b5:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fld dword ptr ds:[sniperZoomValue]
mov edi, dword ptr ds:[unk_baa428]
imul eax, eax, 0190h
mov ebp, dword ptr [eax + unk_b7ce54]
cmp dword ptr ds:[unk_baa430], ebp
mov ebx, dword ptr ds:[unk_baa42c]
mov esi, dword ptr ds:[unk_baa424]
je near ptr loc_58f34e
mov eax, esi
sub eax, 0
mov dword ptr [esp + 010h], ebx
je short loc_58f26d
dec eax
je short loc_58f26f
sub eax, 2
je short loc_58f26f
test esi, esi
je near ptr loc_58f2fc
cmp esi, 5
je near ptr loc_58f2fc
loc_58f210:
mov eax, esi
dec eax
je near ptr loc_58f2bb
dec eax
je short loc_58f27f
dec eax
jne near ptr loc_58f2e3
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58f25b
xor edi, edi
xor esi, esi
loc_58f257:
mov dword ptr [esp + 010h], edi
loc_58f25b:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58f2e3
loc_58f26d:
xor edi, edi
loc_58f26f:
mov ebx, 5
mov esi, 2
mov dword ptr [esp + 010h], ebx
jmp short loc_58f210
loc_58f27f:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58f25b
mov edi, 03E8h
mov esi, 1
jmp short loc_58f257
loc_58f2bb:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58f2e3
mov esi, 3
mov edi, 0BB8h
loc_58f2e3:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58f2fc:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa424], esi
mov dword ptr ds:[unk_baa42c], ebx
mov dword ptr ds:[unk_baa428], edi
fnstsw ax
test ah, 5
jp short loc_58f32e
fstp st(0)
mov dword ptr ds:[unk_baa430], ebp
fld dword ptr ds:[fZero]
jmp near ptr loc_58f47b
loc_58f32e:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58f343
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58f343:
mov dword ptr ds:[unk_baa430], ebp
jmp near ptr loc_58f47b
loc_58f34e:
test esi, esi
mov dword ptr [esp + 01Ch], ebx
je near ptr loc_58f43d
cmp esi, 5
je near ptr loc_58f43d
mov eax, esi
dec eax
je near ptr loc_58f3fc
dec eax
je short loc_58f3c0
dec eax
jne near ptr loc_58f424
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58f3ae
xor edi, edi
xor esi, esi
loc_58f3aa:
mov dword ptr [esp + 010h], edi
loc_58f3ae:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58f424
loc_58f3c0:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58f3ae
mov edi, 03E8h
mov esi, 1
jmp short loc_58f3aa
loc_58f3fc:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58f424
mov esi, 3
mov edi, 0BB8h
loc_58f424:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58f43d:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa424], esi
mov dword ptr ds:[unk_baa42c], ebx
mov dword ptr ds:[unk_baa428], edi
fnstsw ax
test ah, 5
jp short loc_58f466
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_58f47b
loc_58f466:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58f47b
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58f47b:
test esi, esi
je near ptr loc_58f618
call near ptr __ftol2
xor ebx, ebx
test ebp, ebp
mov bl, al
push ebx
jl short loc_58f4d3
push 1
lea ecx, [esp + 024h]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov eax, dword ptr [eax + unk_b7ce54]
add esp, 4
test eax, eax
jge short loc_58f4c6
neg eax
loc_58f4c6:
push eax
push offset a08d
lea ecx, [esp + 028h]
push ecx
jmp short loc_58f513
loc_58f4d3:
push 0
lea edx, [esp + 024h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + unk_b7ce54]
add esp, 4
test eax, eax
jge short loc_58f508
neg eax
loc_58f508:
push eax
push offset a07d
lea edx, [esp + 028h]
push edx
loc_58f513:
call near ptr sprintf
add esp, 0Ch
lea eax, [esp + 0E8h]
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
push 0
call near ptr _ZN5CFont15SetProportionalEh
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 0Ch
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866cac]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 3
call near ptr _ZN5CFont12SetFontStyleEh
push 0
call near ptr _ZN5CFont21SetDropShadowPositionEa
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 01Ch
push ebx
push 0
push 0
push 0
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
fild dword ptr ds:[unk_c17044]
add esp, 4
lea eax, [esp + 0E8h]
fstp dword ptr [esp + 010h]
push eax
fild dword ptr ds:[unk_c17048]
push 0Ch
push ecx
xor ecx, ecx
fmul dword ptr ds:[unk_859524]
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_866c88]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
fld dword ptr [esp + 020h]
add esp, 4
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85950c]
fsubr dword ptr [esp + 01Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
jmp short loc_58f61a
loc_58f618:
fstp st(0)
loc_58f61a:
mov ecx, dword ptr [esp + 018h]
fld dword ptr ds:[sniperZoomValue]
movsx edx, byte ptr [ecx + 0718h]
mov eax, dword ptr ds:[unk_baa410]
imul edx, edx, 01Ch
mov esi, dword ptr [edx + ecx*1 + 05A0h]
mov edi, dword ptr ds:[unk_baa408]
mov ebx, dword ptr ds:[unk_baa40c]
cmp eax, esi
mov esi, dword ptr ds:[unk_baa404]
je near ptr loc_58f7c1
mov eax, esi
sub eax, 0
mov dword ptr [esp + 010h], ebx
je short loc_58f6c1
dec eax
je short loc_58f6c3
sub eax, 2
je short loc_58f6c3
test esi, esi
je near ptr loc_58f768
cmp esi, 5
je near ptr loc_58f768
loc_58f678:
mov eax, esi
dec eax
je near ptr loc_58f723
dec eax
je short loc_58f6d3
dec eax
jne near ptr loc_58f74b
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58f711
xor edi, edi
xor esi, esi
jmp short loc_58f70d
loc_58f6c1:
xor edi, edi
loc_58f6c3:
mov ebx, 5
mov esi, 2
mov dword ptr [esp + 010h], ebx
jmp short loc_58f678
loc_58f6d3:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58f711
mov edi, 03E8h
mov esi, 1
loc_58f70d:
mov dword ptr [esp + 010h], edi
loc_58f711:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58f74b
loc_58f723:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58f74b
mov esi, 3
mov edi, 0BB8h
loc_58f74b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [esp + 018h]
add ebx, eax
loc_58f768:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa404], esi
mov dword ptr ds:[unk_baa40c], ebx
mov dword ptr ds:[unk_baa408], edi
fnstsw ax
test ah, 5
jp short loc_58f791
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_58f7a6
loc_58f791:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58f7a6
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58f7a6:
movsx edx, byte ptr [ecx + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + ecx*1 + 05A0h]
mov dword ptr ds:[unk_baa410], eax
jmp near ptr loc_58f8ee
loc_58f7c1:
test esi, esi
mov dword ptr [esp + 01Ch], ebx
je near ptr loc_58f8b0
cmp esi, 5
je near ptr loc_58f8b0
mov eax, esi
dec eax
je near ptr loc_58f86f
dec eax
je short loc_58f81f
dec eax
jne near ptr loc_58f897
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58f85d
xor edi, edi
xor esi, esi
jmp short loc_58f859
loc_58f81f:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58f85d
mov edi, 03E8h
mov esi, 1
loc_58f859:
mov dword ptr [esp + 010h], edi
loc_58f85d:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58f897
loc_58f86f:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58f897
mov esi, 3
mov edi, 0BB8h
loc_58f897:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58f8b0:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa404], esi
mov dword ptr ds:[unk_baa40c], ebx
mov dword ptr ds:[unk_baa408], edi
fnstsw ax
test ah, 5
jp short loc_58f8d9
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_58f8ee
loc_58f8d9:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58f8ee
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58f8ee:
test esi, esi
fstp dword ptr [esp + 010h]
je near ptr loc_58fac6
fild dword ptr ds:[unk_c17044]
mov esi, dword ptr [esp + 010h]
fild dword ptr ds:[unk_c17048]
push esi
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[g_blendDist_]
call near ptr __ftol2
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
push eax
fmul dword ptr ds:[unk_85950c]
fld st(1)
fmul dword ptr ds:[unk_866c84]
faddp st(1), st(0)
fsubr st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov ebx, dword ptr [esp + 020h]
push eax
push ebx
call near ptr _ZN4CHud14DrawWeaponIconEP4CPediif
mov edi, dword ptr ds:[unk_b7cf28]
add esp, 010h
test edi, edi
je short loc_58f9b9
fild dword ptr ds:[unk_c17044]
push esi
push 0Ch
push ecx
fstp dword ptr [esp + 01Ch]
xor ecx, ecx
fild dword ptr ds:[unk_c17048]
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c80]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
add esp, 0Ch
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859520]
push eax
fmul dword ptr ds:[unk_85950c]
fadd dword ptr ds:[unk_866c7c]
fsubr dword ptr [esp + 018h]
call near ptr __ftol2
push eax
push edi
call near ptr _ZN4CHud14DrawWeaponIconEP4CPediif
add esp, 010h
loc_58f9b9:
fild dword ptr ds:[unk_c17048]
push esi
fmul dword ptr ds:[unk_859524]
fild dword ptr ds:[unk_c17044]
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[g_blendDist_]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_866c78]
faddp st(1), st(0)
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866c84]
push eax
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85950c]
faddp st(1), st(0)
fsubr dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_866c4c]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
call near ptr __ftol2
push eax
push ebx
call near ptr CHud__DrawWeaponAmmo
mov edi, dword ptr ds:[unk_b7cf28]
add esp, 010h
test edi, edi
je near ptr loc_58fac6
fild dword ptr ds:[unk_c17048]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push esi
fmul dword ptr ds:[unk_859524]
push 0Ch
fild dword ptr ds:[unk_c17044]
push ecx
fst dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_866c80]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_866c78]
faddp st(1), st(0)
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
add esp, 0Ch
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_866c84]
push eax
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85950c]
faddp st(1), st(0)
fsubr dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_866c4c]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
call near ptr __ftol2
push eax
push edi
call near ptr CHud__DrawWeaponAmmo
add esp, 010h
loc_58fac6:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01A0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
