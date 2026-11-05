.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPlayerControlData__isRMBJustPressed:near
extern _ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_:near
extern _ZN11CMenuSystem13CreateNewMenuEhPcfffhhhh:near
extern _ZN11CMenuSystem13SwitchOffMenuEh:near
extern _ZN11CMenuSystem14CheckForAcceptEh:near
extern _ZN11CMenuSystem16CheckForSelectedEh:near
extern _ZN11CMenuSystem17SetActiveMenuItemEha:near
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN11CTheScripts23HideAllFrontEndMapBlipsE:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CMenuManager15SaveStatsToFileEv:near
extern _ZN12CMenuManager20CheckFrontEndUpInputEv:near
extern _ZN12CMenuManager22CheckFrontEndDownInputEv:near
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc:near
extern _ZN6CRadar13SetBlipSpriteEii:near
extern _ZN6CRadar15LimitRadarPointER9CVector2D:near
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_:near
extern _ZN6CRadar9ClearBlipEi:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern __ftol2:near
extern aCodeway:byte
extern aFed_bl1:byte
extern aFed_bl2:byte
extern aFed_bl3:byte
extern aFed_bl4:byte
extern aFed_bl5:byte
extern aFem_off:byte
extern aFem_on:byte
extern aFep_opt:byte
extern fOne:byte
extern unk_858b34:byte
extern unk_858b88:byte
extern unk_858bf4:byte
extern unk_858cc8:byte
extern unk_858f48:byte
extern unk_858fd8:byte
extern unk_859030:byte
extern unk_859a44:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_864f94:byte
extern unk_865254:byte
extern unk_86525c:byte
extern unk_865260:byte
extern unk_8653a0:byte
extern unk_8653a2:byte
extern unk_8653a8:byte
extern unk_8653dc:byte
extern unk_8653e0:byte
extern unk_8653e4:byte
extern unk_8653f0:byte
extern unk_8653f4:byte
extern unk_b72f78:byte
extern unk_b72fd0:byte
extern unk_b72fde:byte
extern unk_b72fe0:byte
extern unk_b73010:byte
extern unk_b7301e:byte
extern unk_b73020:byte
extern unk_b731e8:byte
extern unk_b73240:byte
extern unk_b7324e:byte
extern unk_b73250:byte
extern unk_b73280:byte
extern unk_b7328e:byte
extern unk_b73290:byte
extern unk_b733b2:byte
extern unk_b733b4:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733ba:byte
extern unk_b733bc:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_ba67a1:byte
extern unk_ba8280:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c1a590:byte
public _ZN12CMenuManager21AdditionalOptionInputEPhS0_
public loc_5774a5
public loc_5774da
public loc_57750e
public loc_57754a
public loc_577593
public loc_5775e5
public loc_577613
public loc_57764b
public loc_5776a1
public loc_5776c8
public loc_5776cf
public loc_577730
public loc_577790
public loc_5777b0
public loc_577810
public loc_577830
public loc_577898
public loc_5778b0
public loc_577918
public loc_577946
public loc_57797e
public loc_5779d0
public loc_5779f7
public loc_5779fe
public loc_577a66
public loc_577a88
public loc_577aa7
public loc_577ac6
public loc_577aef
public loc_577b1f
public loc_577b48
public loc_577b8c
public loc_577bce
public loc_577c10
public loc_577c50
public loc_577d88
public loc_577dba
public loc_577dc1
public loc_577e03
public loc_577e0c
public loc_577e10
public loc_577e7c
public loc_577ee0
public loc_577f5a
public loc_577f95
public loc_577fc0
public loc_578045
public loc_578070
public loc_5780f5
public loc_578120
public loc_5781ad
public loc_5781d0
public loc_578266
public loc_578270
public loc_5782bd
public loc_5782c3
public loc_57832c
public loc_578390
public loc_57840a
public loc_578450
public loc_578456
public loc_5784c1
public loc_578520
public loc_57859f
public loc_5785e6
public loc_5785ec
public loc_57865c
public loc_5786c0
public loc_578742
public loc_578785
public loc_5787c0
public loc_5787c2
public loc_5787e3
public loc_5787fe
public loc_578800
public loc_578821
public loc_578839
public loc_578851
public loc_578864
public loc_578877
public loc_57897b
public loc_578983
public loc_578998
public loc_5789a0
public loc_5789b5
public loc_5789bd
public loc_5789d2
public loc_5789da
public loc_5789ef
public loc_5789f7
public loc_578a36
public loc_578a97
public loc_578a9f
public loc_578ab4
public loc_578abc
public loc_578ad1
public loc_578ad9
public loc_578aee
public loc_578af6
public loc_578b0b
public loc_578b13
public loc_578b73
public loc_578b8f
public loc_578be8
public loc_578c1c
public loc_578c50
public loc_578c5b
public loc_578c74
public loc_578c84
public loc_578cb1
public loc_578cdf
public loc_578d13
public loc_578d47
public loc_578d4e
.text segment byte public use32 'CODE'
_ZN12CMenuManager21AdditionalOptionInputEPhS0_:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0114h
push ebx
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 015Dh]
sub eax, 0
push edi
je near ptr loc_578cdf
sub eax, 2
je near ptr loc_578c84
sub eax, 3
jne near ptr loc_578d4e
mov al, byte ptr [esi + 05Bh]
test al, al
jne near ptr loc_578d4e
mov byte ptr ds:[unk_ba67a1], 1
fld dword ptr [esi + 06Ch]
fsub dword ptr [esi + 064h]
mov al, byte ptr [esi + 030h]
test al, al
fstp dword ptr [esp + 080h]
fld dword ptr [esi + 064h]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 068h]
fsub dword ptr [esi + 064h]
fstp dword ptr [esp + 078h]
fld dword ptr [esi + 068h]
fadd dword ptr [esi + 064h]
fstp dword ptr [esp + 034h]
fld dword ptr ds:[unk_8653f4]
fsub dword ptr [esi + 068h]
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[unk_8653f0]
fsub dword ptr [esi + 06Ch]
fstp dword ptr [esp + 07Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 064h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 084h]
fmul dword ptr [esp + 07Ch]
fstp dword ptr [esp + 010h]
jge near ptr loc_578877
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 022h], 0
je short loc_5774a5
cmp word ptr [eax + 052h], 0
je near ptr loc_57754a
loc_5774a5:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPlayerControlData__isRMBJustPressed
test al, al
je short loc_5774da
movzx edx, byte ptr [esi + 0EAh]
mov bl, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test bl, bl
je short loc_57754a
loc_5774da:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73250], 0
je short loc_57750e
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b72fe0], 0
je short loc_57754a
loc_57750e:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73290], 0
je near ptr loc_5775e5
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73020], 0
jne near ptr loc_5775e5
loc_57754a:
mov al, byte ptr ds:[_ZN11CTheScripts23HideAllFrontEndMapBlipsE]
test al, al
jne near ptr loc_5775e5
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test al, al
jne near ptr loc_5775e5
mov eax, dword ptr [esi + 02Ch]
test eax, eax
push 03F800000h
mov ecx, offset AudioEngine
push 0
je short loc_577593
push 2
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov ecx, dword ptr [esi + 02Ch]
push ecx
call near ptr _ZN6CRadar9ClearBlipEi
add esp, 4
mov dword ptr [esi + 02Ch], 0
jmp short loc_5775e5
loc_577593:
push 1
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
fld dword ptr [esi + 074h]
mov edx, dword ptr [esi + 070h]
push offset aCodeway
push 2
push 0
sub esp, 0Ch
mov ecx, edx
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [esp + 050h], edx
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
mov dword ptr [esp + 058h], 0
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 4], edx
push 4
mov dword ptr [eax + 8], ecx
call near ptr _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc
push 029h
push eax
mov dword ptr [esi + 02Ch], eax
call near ptr _ZN6CRadar13SetBlipSpriteEii
add esp, 024h
loc_5775e5:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 0Ah], 0
je short loc_577613
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 0Eh], 0
je short loc_57764b
loc_577613:
movzx ecx, byte ptr [esi + 0EAh]
mov bl, byte ptr ds:[unk_b7341b]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test bl, bl
jne short loc_57764b
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b2], 0
je near ptr loc_577918
loc_57764b:
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
sub eax, dword ptr ds:[unk_ba8280]
cmp eax, 014h
jbe near ptr loc_577918
fld dword ptr [esi + 064h]
fcomp dword ptr ds:[unk_864f94]
fnstsw ax
test ah, 5
jp short loc_5776c8
fld dword ptr [esi + 064h]
movzx ecx, byte ptr [esi + 0EAh]
fadd dword ptr ds:[unk_858f48]
push ecx
fstp dword ptr [esi + 064h]
mov bl, byte ptr ds:[unk_b7341b]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test bl, bl
je short loc_5776a1
fld dword ptr [esi + 064h]
fadd dword ptr ds:[unk_8653e4]
fstp dword ptr [esi + 064h]
loc_5776a1:
fld dword ptr [esp + 084h]
fmul dword ptr [esi + 064h]
fsub dword ptr [esp + 02Ch]
fsubr dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 064h]
fsub dword ptr [esp + 07Ch]
fsubr dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
jmp short loc_5776cf
loc_5776c8:
mov dword ptr [esi + 064h], 044898000h
loc_5776cf:
fld dword ptr [esi + 074h]
lea edx, [esp + 0A0h]
fld dword ptr [esi + 070h]
push edx
fstp dword ptr [esp + 0A4h]
lea eax, [esp + 018h]
push eax
fstp dword ptr [esp + 0ACh]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_8653e0]
add esp, 014h
fnstsw ax
test ah, 041h
jne short loc_577790
jmp short loc_577730
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_577730:
fld dword ptr [esi + 070h]
lea ecx, [esp + 0108h]
fsub dword ptr ds:[fOne]
push ecx
lea edx, [esp + 018h]
push edx
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0110h]
fstp dword ptr [esp + 0114h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_8653e0]
add esp, 014h
fnstsw ax
test ah, 041h
je short loc_577730
loc_577790:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
jp short loc_577810
jmp short loc_5777b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5777b0:
fld dword ptr [esi + 070h]
lea eax, [esp + 0118h]
fadd dword ptr ds:[fOne]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0120h]
fstp dword ptr [esp + 0124h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_859a44]
add esp, 014h
fnstsw ax
test ah, 5
jnp short loc_5777b0
loc_577810:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
jp short loc_577898
jmp short loc_577830
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_577830:
fld dword ptr [esi + 074h]
lea eax, [esp + 0110h]
fsub dword ptr ds:[fOne]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 011Ch], edx
fstp dword ptr [esp + 0118h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_859a44]
add esp, 014h
fnstsw ax
test ah, 5
jnp short loc_577830
loc_577898:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_865254]
fnstsw ax
test ah, 041h
jne short loc_577918
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5778b0:
fld dword ptr [esi + 074h]
lea eax, [esp + 088h]
fadd dword ptr ds:[fOne]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 094h], edx
fstp dword ptr [esp + 090h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_865254]
add esp, 014h
fnstsw ax
test ah, 041h
je short loc_5778b0
loc_577918:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 0Eh], 0
je short loc_577946
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 0Ah], 0
je short loc_57797e
loc_577946:
movzx ecx, byte ptr [esi + 0EAh]
mov bl, byte ptr ds:[unk_b7341c]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test bl, bl
jne short loc_57797e
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b4], 0
je near ptr loc_5779fe
loc_57797e:
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
sub eax, dword ptr ds:[unk_ba8280]
cmp eax, 014h
jbe short loc_5779fe
fld dword ptr [esi + 064h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 041h
jne short loc_5779f7
fld dword ptr [esi + 064h]
movzx ecx, byte ptr [esi + 0EAh]
fsub dword ptr ds:[unk_858f48]
push ecx
fstp dword ptr [esi + 064h]
mov bl, byte ptr ds:[unk_b7341c]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
test bl, bl
je short loc_5779d0
fld dword ptr [esi + 064h]
fsub dword ptr ds:[unk_8653e4]
fstp dword ptr [esi + 064h]
loc_5779d0:
fld dword ptr [esp + 084h]
fmul dword ptr [esi + 064h]
fsub dword ptr [esp + 02Ch]
fsubr dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 064h]
fsub dword ptr [esp + 07Ch]
fsubr dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
jmp short loc_5779fe
loc_5779f7:
mov dword ptr [esi + 064h], 043960000h
loc_5779fe:
fld dword ptr [esi + 074h]
lea edx, [esp + 0E0h]
fld dword ptr [esi + 070h]
push edx
fstp dword ptr [esp + 0E4h]
lea eax, [esp + 018h]
push eax
fstp dword ptr [esp + 0ECh]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
movzx ecx, byte ptr [esi + 0EAh]
xor edi, edi
push ecx
mov dword ptr [esp + 044h], edi
call near ptr _ZN4CPad6GetPadEi
add esp, 018h
cmp word ptr ds:[unk_b733b6], di
je short loc_577a66
mov dword ptr [esp + 02Ch], 0FFFFFF80h
loc_577a66:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
je short loc_577a88
mov dword ptr [esp + 02Ch], 080h
loc_577a88:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ba], 0
je short loc_577aa7
mov edi, 0FFFFFF80h
loc_577aa7:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733bc], 0
je short loc_577ac6
mov edi, 080h
loc_577ac6:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax], 0
je short loc_577aef
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
mov di, word ptr [eax]
add esp, 4
loc_577aef:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 2], 0
je short loc_577b1f
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
mov ax, word ptr [eax + 2]
add esp, 4
mov word ptr [esp + 02Ch], ax
loc_577b1f:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax], 0
je short loc_577b48
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
mov di, word ptr [eax]
add esp, 4
loc_577b48:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010h], 0
je short loc_577b8c
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
movsx edx, word ptr [eax + 010h]
mov dword ptr [esp + 014h], edx
add esp, 4
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cc8]
fchs
call near ptr __ftol2
mov dword ptr [esp + 02Ch], eax
loc_577b8c:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], 0
je short loc_577bce
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
movsx edx, word ptr [eax + 012h]
mov dword ptr [esp + 014h], edx
add esp, 4
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
mov dword ptr [esp + 02Ch], eax
loc_577bce:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 014h], 0
je short loc_577c10
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
movsx edx, word ptr [eax + 014h]
mov dword ptr [esp + 014h], edx
add esp, 4
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cc8]
fchs
call near ptr __ftol2
mov edi, eax
loc_577c10:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 016h], 0
je short loc_577c50
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
movsx edx, word ptr [eax + 016h]
mov dword ptr [esp + 014h], edx
add esp, 4
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
mov edi, eax
loc_577c50:
mov al, byte ptr [esi + 0B8h]
test al, al
mov bl, 2
mov byte ptr [esp + 01Fh], 0
je near ptr loc_578266
fild dword ptr [esi + 0C0h]
push 042700000h
mov ecx, esi
mov byte ptr [esp + 02Fh], 032h
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_577e0c
push 043C20000h
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_577e0c
fild dword ptr [esi + 0BCh]
push 042700000h
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_577e0c
push 044110000h
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_577e0c
fld dword ptr [esi + 074h]
lea eax, [esp + 0B0h]
fld dword ptr [esi + 070h]
push eax
fstp dword ptr [esp + 0B4h]
lea ecx, [esp + 018h]
push ecx
fstp dword ptr [esp + 0BCh]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
movzx edx, byte ptr [esi + 0EAh]
mov bl, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 018h
test bl, bl
je near ptr loc_577f95
mov eax, dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esi + 0BCh]
cdq
sub eax, edx
sar eax, 1
cmp ecx, eax
mov byte ptr [esp + 01Fh], 1
mov dword ptr [esp + 010h], ecx
jge short loc_577d88
fild dword ptr [esp + 010h]
push 043A00000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fdivr dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858bf4]
fsubr dword ptr ds:[unk_858bf4]
fchs
jmp short loc_577dba
loc_577d88:
jle short loc_577dc1
fild dword ptr [esp + 010h]
push 043A00000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fsubr dword ptr [esp + 010h]
push 043A00000h
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fdivr dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858bf4]
loc_577dba:
call near ptr __ftol2
mov edi, eax
loc_577dc1:
mov eax, dword ptr ds:[unk_c17048]
mov ecx, dword ptr [esi + 0C0h]
cdq
sub eax, edx
sar eax, 1
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
jge near ptr loc_577f5a
fild dword ptr [esp + 010h]
push 043600000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fdivr dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858bf4]
fsubr dword ptr ds:[unk_858bf4]
fchs
loc_577e03:
call near ptr __ftol2
mov dword ptr [esp + 02Ch], eax
loc_577e0c:
mov bl, byte ptr [esp + 02Bh]
loc_577e10:
test di, di
jle near ptr loc_5782bd
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_865260]
fnstsw ax
test ah, 041h
jnp near ptr loc_578270
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653f4]
fnstsw ax
test ah, 5
jnp near ptr loc_578270
mov al, byte ptr [esp + 01Fh]
test al, al
je near ptr loc_578270
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
sub eax, dword ptr ds:[unk_ba8280]
cmp eax, 014h
jbe short loc_577e7c
movsx ecx, di
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr ds:[unk_858f48]
fsubr dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
loc_577e7c:
fld dword ptr [esi + 074h]
lea edx, [esp + 090h]
fld dword ptr [esi + 070h]
push edx
fstp dword ptr [esp + 094h]
lea eax, [esp + 018h]
push eax
fstp dword ptr [esp + 09Ch]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_865260]
add esp, 014h
fnstsw ax
test ah, 041h
jne near ptr loc_5782bd
jmp short loc_577ee0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_577ee0:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653f4]
fnstsw ax
test ah, 5
jp near ptr loc_5782bd
fld dword ptr [esi + 070h]
lea ecx, [esp + 098h]
fadd dword ptr ds:[fOne]
push ecx
lea edx, [esp + 018h]
push edx
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0A4h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_865260]
add esp, 014h
fnstsw ax
test ah, 041h
je short loc_577ee0
jmp near ptr loc_5782bd
loc_577f5a:
jle near ptr loc_577e0c
fild dword ptr [esp + 010h]
push 043600000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 010h]
push 043600000h
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fdivr dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858bf4]
jmp near ptr loc_577e03
loc_577f95:
fild dword ptr [esi + 0BCh]
mov edx, dword ptr [esp + 020h]
push edx
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_578045
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_577fc0:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jne short loc_578045
fld dword ptr [esi + 070h]
lea eax, [esp + 0100h]
fsub dword ptr ds:[unk_859030]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0108h]
fstp dword ptr [esp + 010Ch]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fild dword ptr [esi + 0BCh]
mov edx, dword ptr [esp + 034h]
add esp, 014h
push edx
fstp dword ptr [esp + 014h]
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_577fc0
loc_578045:
fild dword ptr [esi + 0BCh]
push edx
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_5780f5
jmp short loc_578070
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_578070:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653e0]
fnstsw ax
test ah, 5
jp short loc_5780f5
fld dword ptr [esi + 070h]
lea edx, [esp + 0C0h]
fsub dword ptr ds:[unk_8653dc]
push edx
lea eax, [esp + 018h]
push eax
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0C8h]
fstp dword ptr [esp + 0CCh]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fild dword ptr [esi + 0BCh]
mov ecx, dword ptr [esp + 034h]
add esp, 014h
push ecx
fstp dword ptr [esp + 014h]
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp near ptr loc_578070
loc_5780f5:
fild dword ptr [esi + 0C0h]
mov edx, dword ptr [esp + 024h]
push edx
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_5781ad
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_578120:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jne short loc_5781ad
fld dword ptr [esi + 074h]
lea eax, [esp + 0F0h]
fadd dword ptr ds:[unk_859030]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 0FCh], edx
fstp dword ptr [esp + 0F8h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fild dword ptr [esi + 0C0h]
mov edx, dword ptr [esp + 038h]
add esp, 014h
push edx
fstp dword ptr [esp + 014h]
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_578120
loc_5781ad:
fild dword ptr [esi + 0C0h]
push edx
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_578785
mov edi, edi
loc_5781d0:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_865254]
fnstsw ax
test ah, 5
jp near ptr loc_578785
fld dword ptr [esi + 074h]
lea eax, [esp + 0D0h]
fsub dword ptr ds:[unk_859030]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 0DCh], edx
fstp dword ptr [esp + 0D8h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fild dword ptr [esi + 0C0h]
mov edx, dword ptr [esp + 038h]
add esp, 014h
push edx
fstp dword ptr [esp + 014h]
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp near ptr loc_5781d0
jmp near ptr loc_578785
loc_578266:
mov byte ptr [esp + 01Fh], 1
jmp near ptr loc_577e10
loc_578270:
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov edx, dword ptr ds:[unk_ba8280]
mov eax, ecx
sub eax, edx
cmp eax, 014h
jbe short loc_5782c3
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653e0]
fnstsw ax
test ah, 5
jp short loc_5782c3
movsx ecx, di
movzx edx, bl
neg ecx
imul edx, edx, 7
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858b88]
fimul dword ptr [esp + 010h]
fsubr dword ptr [esi + 070h]
fstp dword ptr [esi + 070h]
loc_5782bd:
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
loc_5782c3:
test di, di
jge near ptr loc_578456
fld dword ptr [esp + 078h]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 1
je near ptr loc_57840a
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653f4]
fnstsw ax
test ah, 041h
je near ptr loc_57840a
mov al, byte ptr [esp + 01Fh]
test al, al
je near ptr loc_57840a
sub ecx, dword ptr ds:[unk_ba8280]
cmp ecx, 014h
jbe short loc_57832c
movsx eax, di
neg eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr ds:[unk_858f48]
fadd dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
loc_57832c:
fld dword ptr [esi + 074h]
lea ecx, [esp + 0A8h]
fld dword ptr [esi + 070h]
push ecx
fstp dword ptr [esp + 0ACh]
lea edx, [esp + 018h]
push edx
fstp dword ptr [esp + 0B4h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 08Ch]
fcomp dword ptr ds:[unk_858b34]
add esp, 014h
fnstsw ax
test ah, 5
jp near ptr loc_578450
jmp short loc_578390
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_578390:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_8653f4]
fnstsw ax
test ah, 041h
jne near ptr loc_578450
fld dword ptr [esi + 070h]
lea eax, [esp + 0B8h]
fsub dword ptr ds:[fOne]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 070h]
fld dword ptr [esi + 074h]
fxch st(1)
fstp dword ptr [esp + 0C0h]
fstp dword ptr [esp + 0C4h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 08Ch]
fcomp dword ptr ds:[unk_858b34]
add esp, 014h
fnstsw ax
test ah, 5
jnp short loc_578390
jmp short loc_578450
loc_57840a:
mov eax, dword ptr ds:[unk_ba8280]
mov edx, ecx
sub edx, eax
cmp edx, 014h
jbe short loc_578456
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jne short loc_578456
movzx eax, bl
imul eax, eax, 7
mov dword ptr [esp + 010h], eax
movsx ecx, di
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmulp st(1), st(0)
fadd dword ptr [esi + 070h]
fstp dword ptr [esi + 070h]
loc_578450:
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
loc_578456:
mov edx, dword ptr [esp + 02Ch]
test dx, dx
jle near ptr loc_5785ec
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_86525c]
fnstsw ax
test ah, 041h
jnp near ptr loc_57859f
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_8653f0]
fnstsw ax
test ah, 5
jnp near ptr loc_57859f
mov al, byte ptr [esp + 01Fh]
test al, al
je near ptr loc_57859f
sub ecx, dword ptr ds:[unk_ba8280]
cmp ecx, 014h
jbe short loc_5784c1
movsx edx, dx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr ds:[unk_858f48]
fsubr dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
loc_5784c1:
fld dword ptr [esi + 074h]
lea eax, [esp + 0C8h]
fld dword ptr [esi + 070h]
push eax
fstp dword ptr [esp + 0CCh]
lea ecx, [esp + 018h]
push ecx
fstp dword ptr [esp + 0D4h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[unk_86525c]
add esp, 014h
fnstsw ax
test ah, 041h
jne near ptr loc_5785e6
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_578520:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_8653f0]
fnstsw ax
test ah, 5
jp near ptr loc_5785e6
fld dword ptr [esi + 074h]
lea eax, [esp + 0D8h]
fsub dword ptr ds:[fOne]
push eax
lea ecx, [esp + 018h]
push ecx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 0E4h], edx
fstp dword ptr [esp + 0E0h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[unk_86525c]
add esp, 014h
fnstsw ax
test ah, 041h
je short loc_578520
jmp short loc_5785e6
loc_57859f:
mov edi, dword ptr ds:[unk_ba8280]
mov eax, ecx
sub eax, edi
cmp eax, 014h
jbe short loc_5785ec
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_865254]
fnstsw ax
test ah, 5
jp short loc_5785ec
movzx ecx, bl
imul ecx, ecx, 7
mov dword ptr [esp + 010h], ecx
movsx edx, dx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmulp st(1), st(0)
fsubr dword ptr [esi + 074h]
fstp dword ptr [esi + 074h]
loc_5785e6:
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
loc_5785ec:
mov edx, dword ptr [esp + 02Ch]
test dx, dx
jge near ptr loc_578785
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 1
je near ptr loc_578742
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_8653f0]
fnstsw ax
test ah, 041h
je near ptr loc_578742
mov al, byte ptr [esp + 01Fh]
test al, al
je near ptr loc_578742
sub ecx, dword ptr ds:[unk_ba8280]
cmp ecx, 014h
jbe short loc_57865c
movsx eax, dx
neg eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr ds:[unk_858f48]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
loc_57865c:
fld dword ptr [esi + 074h]
lea ecx, [esp + 0E8h]
fld dword ptr [esi + 070h]
push ecx
fstp dword ptr [esp + 0ECh]
lea edx, [esp + 018h]
push edx
fstp dword ptr [esp + 0F4h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 094h]
fcomp dword ptr ds:[unk_858b34]
add esp, 014h
fnstsw ax
test ah, 5
jp near ptr loc_578785
jmp short loc_5786c0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5786c0:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_8653f0]
fnstsw ax
test ah, 041h
jne near ptr loc_578785
fld dword ptr [esi + 074h]
lea ecx, [esp + 0F8h]
fadd dword ptr ds:[fOne]
push ecx
lea edx, [esp + 018h]
push edx
fst dword ptr [esi + 074h]
fld dword ptr [esi + 070h]
fxch st(1)
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [esp + 0104h], eax
fstp dword ptr [esp + 0100h]
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
fld dword ptr [esp + 094h]
fcomp dword ptr ds:[unk_858b34]
add esp, 014h
fnstsw ax
test ah, 5
jnp short loc_5786c0
jmp short loc_578785
loc_578742:
sub ecx, dword ptr ds:[unk_ba8280]
cmp ecx, 014h
jbe short loc_578785
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jne short loc_578785
movsx eax, dx
movzx ecx, bl
neg eax
imul ecx, ecx, 7
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[unk_858b88]
fimul dword ptr [esp + 010h]
fadd dword ptr [esi + 074h]
fstp dword ptr [esi + 074h]
loc_578785:
fld dword ptr [esi + 06Ch]
fsub dword ptr [esi + 064h]
fld dword ptr [esi + 064h]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 068h]
fsub dword ptr [esi + 064h]
fld dword ptr [esi + 068h]
fadd dword ptr [esi + 064h]
fstp dword ptr [esp + 034h]
fcom dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne short loc_5787c0
fsub dword ptr ds:[unk_858b34]
fsubr dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
jmp short loc_5787c2
loc_5787c0:
fstp st(0)
loc_5787c2:
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_865260]
fnstsw ax
test ah, 5
jp short loc_5787e3
fld dword ptr ds:[unk_865260]
fsub dword ptr [esp + 034h]
fadd dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
loc_5787e3:
fcom dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne short loc_5787fe
fsub dword ptr ds:[unk_858b34]
fsubr dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
jmp short loc_578800
loc_5787fe:
fstp st(0)
loc_578800:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_86525c]
fnstsw ax
test ah, 5
jp short loc_578821
fld dword ptr ds:[unk_86525c]
fsub dword ptr [esp + 030h]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
loc_578821:
fld dword ptr [esi + 070h]
mov edx, 0453B8000h
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_578839
mov dword ptr [esi + 070h], edx
loc_578839:
fld dword ptr [esi + 070h]
mov ecx, 0C53B8000h
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 5
jp short loc_578851
mov dword ptr [esi + 070h], ecx
loc_578851:
fld dword ptr [esi + 074h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_578864
mov dword ptr [esi + 074h], edx
loc_578864:
fld dword ptr [esi + 074h]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 5
jp short loc_578877
mov dword ptr [esi + 074h], ecx
loc_578877:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b731e8], 0
je near ptr loc_578a36
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b72f78], 0
je near ptr loc_578a36
cmp byte ptr [esi + 030h], 09Dh
jne near ptr loc_578a36
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push 1
push 1
push 1
push 2
push 042C80000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
push 0437A0000h
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 0429A0000h
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
push offset aFep_opt
push 0
call near ptr _ZN11CMenuSystem13CreateNewMenuEhPcfffhhhh
push 0
push 0
push 0
push 0
push 0
push 0
push 0
push offset aFed_bl5
push offset aFed_bl4
push offset aFed_bl3
push offset aFed_bl2
push offset aFed_bl1
push 0
push 0
push eax
mov byte ptr [esi + 030h], al
call near ptr _ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_
mov al, byte ptr [esi + 045h]
mov edi, dword ptr ds:[unk_8653a8]
mov ebx, dword ptr ds:[aFem_off]
mov cx, word ptr ds:[unk_8653a0]
mov edx, dword ptr ds:[aFem_on]
add esp, 060h
test al, al
mov al, byte ptr ds:[unk_8653a2]
je short loc_57897b
mov dword ptr [esp + 044h], edx
mov word ptr [esp + 048h], cx
mov byte ptr [esp + 04Ah], al
jmp short loc_578983
loc_57897b:
mov dword ptr [esp + 044h], ebx
mov dword ptr [esp + 048h], edi
loc_578983:
cmp byte ptr [esi + 046h], 0
je short loc_578998
mov dword ptr [esp + 04Eh], edx
mov word ptr [esp + 052h], cx
mov byte ptr [esp + 054h], al
jmp short loc_5789a0
loc_578998:
mov dword ptr [esp + 04Eh], ebx
mov dword ptr [esp + 052h], edi
loc_5789a0:
cmp byte ptr [esi + 047h], 0
je short loc_5789b5
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 05Ch], cx
mov byte ptr [esp + 05Eh], al
jmp short loc_5789bd
loc_5789b5:
mov dword ptr [esp + 058h], ebx
mov dword ptr [esp + 05Ch], edi
loc_5789bd:
cmp byte ptr [esi + 048h], 0
je short loc_5789d2
mov dword ptr [esp + 062h], edx
mov word ptr [esp + 066h], cx
mov byte ptr [esp + 068h], al
jmp short loc_5789da
loc_5789d2:
mov dword ptr [esp + 062h], ebx
mov dword ptr [esp + 066h], edi
loc_5789da:
cmp byte ptr [esi + 049h], 0
je short loc_5789ef
mov dword ptr [esp + 06Ch], edx
mov word ptr [esp + 070h], cx
mov byte ptr [esp + 072h], al
jmp short loc_5789f7
loc_5789ef:
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], edi
loc_5789f7:
push 0
push 0
push 0
push 0
push 0
push 0
push 0
lea ecx, [esp + 088h]
push ecx
lea edx, [esp + 082h]
push edx
lea eax, [esp + 07Ch]
push eax
lea ecx, [esp + 076h]
push ecx
xor eax, eax
mov al, byte ptr [esi + 030h]
lea edx, [esp + 070h]
push edx
push 0
push 1
push eax
call near ptr _ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_
add esp, 03Ch
loc_578a36:
xor eax, eax
mov al, byte ptr [esi + 030h]
test al, al
jl near ptr loc_578be8
push eax
call near ptr _ZN11CMenuSystem14CheckForAcceptEh
add esp, 4
test al, al
jl near ptr loc_578b8f
movsx ecx, al
lea eax, [ecx + esi*1 + 045h]
cmp byte ptr [eax], 0
sete dl
mov byte ptr [eax], dl
mov al, byte ptr [esi + 045h]
mov edi, dword ptr ds:[unk_8653a8]
mov ebx, dword ptr ds:[aFem_off]
mov cx, word ptr ds:[unk_8653a0]
mov edx, dword ptr ds:[aFem_on]
test al, al
mov al, byte ptr ds:[unk_8653a2]
je short loc_578a97
mov dword ptr [esp + 044h], edx
mov word ptr [esp + 048h], cx
mov byte ptr [esp + 04Ah], al
jmp short loc_578a9f
loc_578a97:
mov dword ptr [esp + 044h], ebx
mov dword ptr [esp + 048h], edi
loc_578a9f:
cmp byte ptr [esi + 046h], 0
je short loc_578ab4
mov dword ptr [esp + 04Eh], edx
mov word ptr [esp + 052h], cx
mov byte ptr [esp + 054h], al
jmp short loc_578abc
loc_578ab4:
mov dword ptr [esp + 04Eh], ebx
mov dword ptr [esp + 052h], edi
loc_578abc:
cmp byte ptr [esi + 047h], 0
je short loc_578ad1
mov dword ptr [esp + 058h], edx
mov word ptr [esp + 05Ch], cx
mov byte ptr [esp + 05Eh], al
jmp short loc_578ad9
loc_578ad1:
mov dword ptr [esp + 058h], ebx
mov dword ptr [esp + 05Ch], edi
loc_578ad9:
cmp byte ptr [esi + 048h], 0
je short loc_578aee
mov dword ptr [esp + 062h], edx
mov word ptr [esp + 066h], cx
mov byte ptr [esp + 068h], al
jmp short loc_578af6
loc_578aee:
mov dword ptr [esp + 062h], ebx
mov dword ptr [esp + 066h], edi
loc_578af6:
cmp byte ptr [esi + 049h], 0
je short loc_578b0b
mov dword ptr [esp + 06Ch], edx
mov word ptr [esp + 070h], cx
mov byte ptr [esp + 072h], al
jmp short loc_578b13
loc_578b0b:
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], edi
loc_578b13:
push 0
push 0
push 0
push 0
push 0
push 0
push 0
lea eax, [esp + 088h]
push eax
lea ecx, [esp + 082h]
push ecx
lea edx, [esp + 07Ch]
push edx
lea eax, [esp + 076h]
push eax
xor edx, edx
mov dl, byte ptr [esi + 030h]
lea ecx, [esp + 070h]
push ecx
push 0
push 1
push edx
call near ptr _ZN11CMenuSystem10InsertMenuEhhPcS0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_S0_
xor eax, eax
mov al, byte ptr [esi + 030h]
push eax
call near ptr _ZN11CMenuSystem16CheckForSelectedEh
add esp, 040h
cmp al, 4
jne short loc_578b73
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
push 0
push ecx
call near ptr _ZN11CMenuSystem17SetActiveMenuItemEha
add esp, 8
jmp short loc_578b8f
loc_578b73:
xor edx, edx
mov dl, byte ptr [esi + 030h]
push edx
call near ptr _ZN11CMenuSystem16CheckForSelectedEh
inc al
push eax
xor eax, eax
mov al, byte ptr [esi + 030h]
push eax
call near ptr _ZN11CMenuSystem17SetActiveMenuItemEha
add esp, 0Ch
loc_578b8f:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b731e8], 0
jne short loc_578be8
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b72f78], 0
jne short loc_578be8
push 03F800000h
push 0
push 2
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
xor eax, eax
mov al, byte ptr [esi + 030h]
push eax
call near ptr _ZN11CMenuSystem13SwitchOffMenuEh
add esp, 4
mov byte ptr [esi + 030h], 09Dh
loc_578be8:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73240], 0
je short loc_578c1c
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b72fd0], 0
je short loc_578c50
loc_578c1c:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73280], 0
je short loc_578c5b
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73010], 0
jne short loc_578c5b
loc_578c50:
mov al, byte ptr [esi + 04Ah]
test al, al
sete dl
mov byte ptr [esi + 04Ah], dl
loc_578c5b:
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov esi, dword ptr ds:[unk_ba8280]
mov ecx, eax
sub ecx, esi
cmp ecx, 014h
jbe short loc_578c74
mov dword ptr ds:[unk_ba8280], eax
loc_578c74:
mov byte ptr ds:[unk_ba67a1], 0
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 8
loc_578c84:
mov ecx, esi
call near ptr _ZN12CMenuManager20CheckFrontEndUpInputEv
test al, al
je short loc_578cb1
mov al, byte ptr [esi + 8]
cmp al, 013h
jae short loc_578cb1
movzx edx, al
shl edx, 5
mov ecx, dword ptr [edx + unk_c1a590]
test ecx, ecx
je short loc_578cb1
inc al
mov byte ptr [esi + 8], al
mov eax, dword ptr [ebp + 8]
mov byte ptr [eax], 1
loc_578cb1:
mov ecx, esi
call near ptr _ZN12CMenuManager22CheckFrontEndDownInputEv
test al, al
je near ptr loc_578d4e
mov al, byte ptr [esi + 8]
cmp al, 3
jbe near ptr loc_578d4e
mov ecx, dword ptr [ebp + 0Ch]
dec al
mov byte ptr [esi + 8], al
mov byte ptr [ecx], 1
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 8
loc_578cdf:
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7324e], 0
je short loc_578d13
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b72fde], 0
je short loc_578d47
loc_578d13:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7328e], 0
je short loc_578d4e
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7301e], 0
jne short loc_578d4e
loc_578d47:
mov ecx, esi
call near ptr _ZN12CMenuManager15SaveStatsToFileEv
loc_578d4e:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
