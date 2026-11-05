.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern GetVideoModeStringArray_:near
extern HudColour:byte
extern TheText:byte
extern _RwEngineInstance:byte
extern _Z13GxtCharStrcatPcS_:near
extern _Z13GxtCharStrlenPKc:near
extern _Z14AsciiToGxtCharPKcPc:near
extern _Z23GetSavedGameDateAndTimei:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6CallocEjj:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN12CAudioEngine19GetRadioStationNameEa:near
extern _ZN12CMenuManager10CheckHoverEiiii:near
extern _ZN12CMenuManager10PrintBriefEv:near
extern _ZN12CMenuManager10PrintStatsEv:near
extern _ZN12CMenuManager13DisplaySliderEffffffi:near
extern _ZN12CMenuManager13SetHelperTextEi:near
extern _ZN12CMenuManager15PrintRadioIconsEv:near
extern _ZN12CMenuManager15ResetHelperTextEv:near
extern _ZN12CMenuManager17DisplayHelperTextEPc:near
extern _ZN12CMenuManager28DrawContollerScreenExtraTextEi:near
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN19CGenericGameStorage18GetNameOfSavedGameEi:near
extern _ZN19CGenericGameStorage8ms_SlotsE:byte
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14GetNumberLinesEffPt:near
extern _ZN5CFont14GetStringWidthEPthh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN8CVehicle20m_bEnableMouseFlyingE:byte
extern _ZN8CVehicle22m_bEnableMouseSteeringE:byte
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern __ftol2:near
extern _mouseInvertY:byte
extern aD:byte
extern aFea_pr1:byte
extern aFea_pr2:byte
extern aFea_pr3:byte
extern aFec_mou:byte
extern aFed_aas:byte
extern aFed_fxh:byte
extern aFed_fxl:byte
extern aFed_fxm:byte
extern aFed_fxv:byte
extern aFed_rdb:byte
extern aFed_rdm:byte
extern aFed_res:byte
extern aFej_tit:byte
extern aFel_eng:byte
extern aFel_fre:byte
extern aFel_ger:byte
extern aFel_ita:byte
extern aFel_spa:byte
extern aFem_off:byte
extern aFem_on:byte
extern aFem_slD:byte
extern aFeq_srw:byte
extern aFes_lcg:byte
extern aFesz_cs:byte
extern aFesz_qc:byte
extern aFesz_qo:byte
extern aFesz_qq:byte
extern aFet_ccn:byte
extern aFet_scn:byte
extern aScreens:byte
extern a___:byte
extern fVehicleLODDistance:byte
extern gGxtString:byte
extern gGxtString2:byte
extern gString:byte
extern g_fx:byte
extern sprintf:near
extern unk_858620:byte
extern unk_858a10:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85a7d4:byte
extern unk_8651a8:byte
extern unk_86524c:byte
extern unk_865294:byte
extern unk_8652a8:byte
extern unk_8652b8:byte
extern unk_865358:byte
extern unk_865390:byte
extern unk_865434:byte
extern unk_865438:byte
extern unk_86543c:byte
extern unk_865440:byte
extern unk_865444:byte
extern unk_865448:byte
extern unk_86544c:byte
extern unk_865450:byte
extern unk_865464:byte
extern unk_865510:byte
extern unk_865514:byte
extern unk_865518:byte
extern unk_865544:byte
extern unk_865548:byte
extern unk_86554c:byte
extern unk_8ce00c:byte
extern unk_8ce00e:byte
extern unk_8ce012:byte
extern unk_8ce013:byte
extern unk_8ce01b:byte
extern unk_8ce01e:byte
extern unk_8ce020:byte
extern unk_8ce022:byte
extern unk_c16ebc:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager17DrawStandardMenusEh
public loc_57953f
public loc_579548
public loc_57954f
public loc_579583
public loc_5795a7
public loc_5795b7
public loc_5795c9
public loc_5795d9
public loc_57963d
public loc_57964d
public loc_57965f
public loc_57966f
public loc_5796a0
public loc_5796f0
public loc_579700
public loc_579712
public loc_579722
public loc_5797a1
public loc_5797b7
public loc_5797cd
public loc_5797f1
public loc_5797fd
public loc_579813
public loc_579818
public loc_579824
public loc_57983b
public loc_57984b
public loc_57985d
public loc_57986d
public loc_5798a6
public loc_5798be
public loc_5798c7
public loc_5798f0
public loc_579952
public loc_579965
public loc_57997b
public loc_57998b
public loc_5799ac
public loc_5799cf
public loc_5799e2
public loc_5799fb
public loc_579a0e
public loc_579a34
public loc_579a82
public loc_579a9c
public loc_579ac3
public loc_579ac7
public loc_579ac9
public loc_579af5
public loc_579afe
public loc_579b0d
public loc_579b40
public loc_579b60
public loc_579c1c
public loc_579c29
public loc_579c43
public loc_579c50
public loc_579cbe
public loc_579cd8
public loc_579d27
public loc_579d50
public loc_579d6b
public loc_579d72
public loc_579d73
public loc_579d7a
public loc_579d7e
public loc_579db1
public loc_579db9
public loc_579dc1
public loc_579dd6
public loc_579dde
public loc_579de6
public loc_579dee
public loc_579e05
public loc_579e0f
public loc_579e19
public loc_579e23
public loc_579e2d
public loc_579e37
public loc_579e53
public loc_579e5d
public loc_579e67
public loc_579e6f
public loc_579e7a
public loc_579e9a
public loc_579ea4
public loc_579eae
public loc_579ec8
public loc_579ed2
public loc_579edc
public loc_579ee6
public loc_579ef0
public loc_579ef8
public loc_579f0e
public loc_579f13
public loc_579f4f
public loc_579f57
public loc_579f65
public loc_579f6f
public loc_579f77
public loc_579f7f
public loc_579f87
public loc_579f8f
public loc_579f97
public loc_579f9d
public loc_579fa6
public loc_579fb0
public loc_579fc5
public loc_579fca
public loc_57a005
public loc_57a01a
public loc_57a01f
public loc_57a05a
public loc_57a086
public loc_57a0a8
public loc_57a0b4
public loc_57a0bf
public loc_57a0c7
public loc_57a0d3
public loc_57a125
public loc_57a141
public loc_57a157
public loc_57a15c
public loc_57a161
public loc_57a166
public loc_57a168
public loc_57a1a6
public loc_57a1ba
public loc_57a1db
public loc_57a1ef
public loc_57a202
public loc_57a259
public loc_57a26c
public loc_57a292
public loc_57a2b4
public loc_57a2d5
public loc_57a2e8
public loc_57a30b
public loc_57a32a
public loc_57a33f
public loc_57a352
public loc_57a368
public loc_57a378
public loc_57a385
public loc_57a3bd
public loc_57a3d1
public loc_57a3e5
public loc_57a3f1
public loc_57a40d
public loc_57a4af
public loc_57a4d7
public loc_57a503
public loc_57a50c
public loc_57a5f1
public loc_57a639
public loc_57a681
public loc_57a6c2
public loc_57a703
public loc_57a747
public loc_57a756
public loc_57a79a
public loc_57a7a9
public loc_57a7e2
public loc_57a7fd
public loc_57a81e
public loc_57a847
public loc_57a872
public loc_57a887
public loc_57a89a
public loc_57a953
public loc_57a9dc
public loc_57a9f4
public loc_57aa12
public loc_57aa3b
public loc_57aa66
public loc_57aa7b
public loc_57aa8e
public loc_57ab4e
public loc_57ac0a
public loc_57ac25
public loc_57ac46
public loc_57ac75
public loc_57aca6
public loc_57acb8
public loc_57acc8
public loc_57ad8b
public loc_57ae14
public loc_57ae2c
public loc_57ae4a
public loc_57ae70
public loc_57ae98
public loc_57aeaa
public loc_57aeba
public loc_57af6e
public loc_57aff2
public loc_57b027
public loc_57b042
public loc_57b05a
public loc_57b078
public loc_57b0a1
public loc_57b0cc
public loc_57b0de
public loc_57b0ee
public loc_57b1a2
public loc_57b229
public loc_57b233
public loc_57b266
public loc_57b26e
public loc_57b293
public loc_57b2bf
public loc_57b2c8
public loc_57b2d8
public loc_57b2f0
public loc_57b310
public loc_57b380
public loc_57b3ac
public loc_57b3c0
public loc_57b3d0
public loc_57b3e8
public loc_57b40c
public loc_57b414
.text segment byte public use32 'CODE'
_ZN12CMenuManager17DrawStandardMenusEh:
sub esp, 0120h
push ebx
push ebp
push esi
push edi
push 0
push 0
mov ebp, ecx
mov dword ptr [esp + 034h], 0
mov byte ptr [esp + 023h], 1
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 1
call near ptr _ZN5CFont14SetOrientationEh
mov eax, dword ptr ds:[unk_c17044]
add eax, -0Ah
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
add esp, 0Ch
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 041200000h
call near ptr _ZN5CFont19SetRightJustifyWrapEf
fild dword ptr ds:[unk_c17044]
add esp, 4
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
movsx eax, byte ptr [ebp + 015Dh]
mov bl, byte ptr [esp + 0138h]
add esp, 4
sub eax, 0
mov esi, 01C0h
mov edi, 0280h
je short loc_579548
sub eax, 2
je short loc_57953f
dec eax
jne short loc_57954f
test bl, bl
je near ptr loc_5796a0
mov ecx, ebp
call near ptr _ZN12CMenuManager15PrintRadioIconsEv
jmp short loc_57954f
loc_57953f:
mov ecx, ebp
call near ptr _ZN12CMenuManager10PrintBriefEv
jmp short loc_57954f
loc_579548:
mov ecx, ebp
call near ptr _ZN12CMenuManager10PrintStatsEv
loc_57954f:
test bl, bl
je near ptr loc_5796a0
mov al, byte ptr [ebp + 015Dh]
movsx ecx, al
imul ecx, ecx, 0E2h
mov dl, byte ptr [ecx + aScreens]
test dl, dl
je near ptr loc_5796a0
cmp al, 5
jne short loc_579583
mov al, byte ptr [ebp + 078h]
test al, al
jne near ptr loc_5796a0
loc_579583:
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 8
cmp eax, esi
jne short loc_5795a7
mov dword ptr [esp + 020h], 040066666h
jmp short loc_5795b7
loc_5795a7:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_86554c]
fstp dword ptr [esp + 020h]
loc_5795b7:
cmp dword ptr ds:[unk_c17044], edi
jne short loc_5795c9
mov dword ptr [esp + 01Ch], 03FA66666h
jmp short loc_5795d9
loc_5795c9:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865548]
fstp dword ptr [esp + 01Ch]
loc_5795d9:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 3
lea ecx, [esp + 034h]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 5
lea eax, [esp + 034h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov eax, dword ptr ds:[unk_c17048]
add esp, 4
cmp eax, esi
jne short loc_57963d
mov dword ptr [esp + 020h], 041E00000h
jmp short loc_57964d
loc_57963d:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858620]
fstp dword ptr [esp + 020h]
loc_57964d:
cmp dword ptr ds:[unk_c17044], edi
jne short loc_57965f
mov dword ptr [esp + 01Ch], 042200000h
jmp short loc_57966f
loc_57965f:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858620]
fstp dword ptr [esp + 01Ch]
loc_57966f:
movsx edx, byte ptr [ebp + 015Dh]
imul edx, edx, 0E2h
add edx, offset aScreens
push edx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 024h]
push eax
push ecx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_5796a0:
movsx edx, byte ptr [ebp + 015Dh]
imul edx, edx, 0E2h
cmp byte ptr [edx + unk_8ce012], 1
db 0Fh,085h,0ECh,01h,00h,00h ; jne 0x5798a6
mov eax, dword ptr ds:[unk_c17044]
add eax, -028h
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 8
cmp eax, esi
jne short loc_5796f0
mov dword ptr [esp + 020h], 03F99999Ah
jmp short loc_579700
loc_5796f0:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865544]
fstp dword ptr [esp + 020h]
loc_579700:
cmp dword ptr ds:[unk_c17044], edi
jne short loc_579712
mov dword ptr [esp + 01Ch], 03EFAE147h
jmp short loc_579722
loc_579712:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865390]
fstp dword ptr [esp + 01Ch]
loc_579722:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push ecx
push edx
call near ptr _ZN5CFont12SetScaleLangEf
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 040h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 0FFh
push 06Bh
push 05Ah
push 04Ah
lea ecx, [esp + 040h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
movsx eax, byte ptr [ebp + 015Dh]
lea ecx, [eax - 6]
add esp, 4
cmp ecx, 01Dh
db 0Fh,087h,080h,00h,00h,00h ; ja 0x579813
db 0Fh,0B6h,091h ; movzx edx, byte ptr [ecx + 0x57b2f0]
dd offset loc_57b2f0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x57b2d8]
dd offset loc_57b2d8
loc_5797a1:
mov cl, byte ptr [ebp + 0E9h]
test cl, cl
mov ecx, offset TheText
je short loc_579818
push offset aFesz_qq
jmp short loc_579824
loc_5797b7:
mov cl, byte ptr [ebp + 0E9h]
test cl, cl
mov ecx, offset TheText
je short loc_579818
push offset aFeq_srw
jmp short loc_579824
loc_5797cd:
movsx ecx, byte ptr [ebp + 015Fh]
mov ecx, dword ptr [ecx*4 + unk_c16ebc]
sub ecx, 0
je short loc_5797f1
sub ecx, 2
mov ecx, offset TheText
jne short loc_579818
push offset aFesz_qc
jmp short loc_579824
loc_5797f1:
push offset aFesz_qo
mov ecx, offset TheText
jmp short loc_579824
loc_5797fd:
mov cl, byte ptr [ebp + 0E9h]
test cl, cl
mov ecx, offset TheText
je short loc_579818
push offset aFes_lcg
jmp short loc_579824
loc_579813:
mov ecx, offset TheText
loc_579818:
imul eax, eax, 0E2h
add eax, offset unk_8ce013
push eax
loc_579824:
call near ptr _ZN5CText3GetEPKc
cmp dword ptr ds:[unk_c17048], esi
jne short loc_57983b
mov dword ptr [esp + 020h], 042C20000h
jmp short loc_57984b
loc_57983b:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865518]
fstp dword ptr [esp + 020h]
loc_57984b:
cmp dword ptr ds:[unk_c17044], edi
jne short loc_57985d
mov dword ptr [esp + 01Ch], 042700000h
jmp short loc_57986d
loc_57985d:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652b8]
fstp dword ptr [esp + 01Ch]
loc_57986d:
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 020h]
push edx
push eax
call near ptr _ZN5CFont11PrintStringEffPc
mov ecx, dword ptr ds:[unk_c17044]
add ecx, -0Ah
mov dword ptr [esp + 034h], ecx
fild dword ptr [esp + 034h]
add esp, 8
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 041200000h
call near ptr _ZN5CFont19SetRightJustifyWrapEf
add esp, 8
loc_5798a6:
cmp byte ptr [ebp + 015Dh], 026h
jne short loc_5798c7
mov al, byte ptr [ebp + 01B09h]
test al, al
je short loc_5798be
mov byte ptr [esp + 01Bh], 0
loc_5798be:
push -8
mov ecx, ebp
call near ptr _ZN12CMenuManager28DrawContollerScreenExtraTextEi
loc_5798c7:
movsx eax, byte ptr [ebp + 015Dh]
imul eax, eax, 0E2h
mov cl, byte ptr [eax + unk_8ce012]
xor edx, edx
cmp cl, 1
sete dl
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 030h], edx
mov edi, edi
loc_5798f0:
mov ebx, dword ptr [esp + 024h]
lea edi, [ebx + ebx*8]
shl edi, 1
mov al, byte ptr [edi + eax*1 + unk_8ce01b]
xor ecx, ecx
cmp al, 9
sete cl
xor esi, esi
mov dword ptr [esp + 010h], edi
dec ecx
and ecx, 0Ah
add ecx, 014h
cmp al, 1
mov dword ptr [esp + 014h], ecx
jl near ptr loc_5799ac
cmp al, 8
jg near ptr loc_5799ac
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 1
call near ptr _ZN5CFont7SetEdgeEa
mov eax, dword ptr ds:[unk_c17048]
add esp, 8
cmp eax, 01C0h
jne short loc_579952
mov dword ptr [esp + 094h], 03F733333h
jmp short loc_579965
loc_579952:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865514]
fstp dword ptr [esp + 094h]
loc_579965:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_57997b
mov dword ptr [esp + 040h], 03ED70A3Eh
jmp short loc_57998b
loc_57997b:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865510]
fstp dword ptr [esp + 040h]
loc_57998b:
mov edx, dword ptr [esp + 094h]
mov eax, dword ptr [esp + 040h]
push edx
push eax
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
lea ecx, [esp + 0D0h]
jmp near ptr loc_579a34
loc_5799ac:
push 2
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 4
cmp eax, 01C0h
jne short loc_5799cf
mov dword ptr [esp + 09Ch], 03F800000h
jmp short loc_5799e2
loc_5799cf:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 09Ch]
loc_5799e2:
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
jne short loc_5799fb
db 0C7h,084h,024h,08Ch,00h,00h,00h,033h,033h,033h,03Fh ; mov dword ptr [esp + 0x8c], 0x3f333333
jmp short loc_579a0e
loc_5799fb:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865434]
dd offset unk_865434
db 0D9h,09Ch,024h,08Ch,00h,00h,00h ; fstp dword ptr [esp + 0x8c]
loc_579a0e:
db 08Bh,094h,024h,09Ch,00h,00h,00h ; mov edx, dword ptr [esp + 0x9c]
db 08Bh,084h,024h,08Ch,00h,00h,00h ; mov eax, dword ptr [esp + 0x8c]
db 052h ; push edx
db 050h ; push eax
call near ptr _ZN5CFont8SetScaleEf
db 06Ah,02h ; push 2
call near ptr _ZN5CFont7SetEdgeEa
db 083h,0C4h,0Ch ; add esp, 0xc
db 08Dh,08Ch,024h,0E8h,00h,00h,00h ; lea ecx, [esp + 0xe8]
loc_579a34:
db 068h,0FFh,00h,00h,00h ; push 0xff
push 0
push 0
db 06Ah,00h ; push 0
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 051h ; push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 083h,0C4h,04h ; add esp, 4
db 03Bh,0D8h ; cmp ebx, eax
jne short loc_579a82
db 08Ah,045h,078h ; mov al, byte ptr [ebp + 0x78]
db 084h,0C0h ; test al, al
je short loc_579a82
db 068h,0FFh,00h,00h,00h ; push 0xff
db 068h,0F1h,00h,00h,00h ; push 0xf1
db 068h,0CBh,00h,00h,00h ; push 0xcb
db 068h,0ACh,00h,00h,00h ; push 0xac
db 08Dh,08Ch,024h,0F4h,00h,00h,00h ; lea ecx, [esp + 0xf4]
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,010h ; mov edx, dword ptr [eax]
db 052h ; push edx
jmp short loc_579a9c
loc_579a82:
db 068h,0FFh,00h,00h,00h ; push 0xff
db 06Ah,06Bh ; push 0x6b
db 06Ah,05Ah ; push 0x5a
db 06Ah,04Ah ; push 0x4a
db 08Dh,08Ch,024h,0ECh,00h,00h,00h ; lea ecx, [esp + 0xec]
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,00h ; mov eax, dword ptr [eax]
db 050h ; push eax
loc_579a9c:
call near ptr _ZN5CFont8SetColorE5CRGBA
db 0Fh,0BEh,08Dh,05Dh,01h,00h,00h ; movsx ecx, byte ptr [ebp + 0x15d]
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 0Fh,0BEh,084h,039h ; movsx eax, byte ptr [ecx + edi + 0x8ce022]
dd offset unk_8ce022
db 083h,0C4h,04h ; add esp, 4
db 048h ; dec eax
je short loc_579ac7
db 048h ; dec eax
je short loc_579ac3
db 06Ah,00h ; push 0
jmp short loc_579ac9
loc_579ac3:
db 06Ah,02h ; push 2
jmp short loc_579ac9
loc_579ac7:
db 06Ah,01h ; push 1
loc_579ac9:
call near ptr _ZN5CFont14SetOrientationEh
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 08Dh,04h,03Ah ; lea eax, [edx + edi]
db 083h,0C4h,04h ; add esp, 4
db 066h,083h,0B8h ; cmp word ptr [eax + 0x8ce01e], 0
dd offset unk_8ce01e
db 00h
jne short loc_579af5
db 066h,083h,0B8h ; cmp word ptr [eax + 0x8ce020], 0
dd offset unk_8ce020
db 00h
je short loc_579afe
loc_579af5:
db 080h,0B8h ; cmp byte ptr [eax + 0x8ce01b], 9
dd offset unk_8ce01b
db 09h
jne short loc_579b60
loc_579afe:
db 085h,0DBh ; test ebx, ebx
je short loc_579b40
db 083h,0FBh,01h ; cmp ebx, 1
jne short loc_579b0d
db 039h,05Ch,024h,030h ; cmp dword ptr [esp + 0x30], ebx
je short loc_579b40
loc_579b0d:
db 066h,08Bh,088h ; mov cx, word ptr [eax + 0x8ce00c]
dd offset unk_8ce00c
db 066h,089h,088h ; mov word ptr [eax + 0x8ce01e], cx
dd offset unk_8ce01e
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 08Dh,04h,03Ah ; lea eax, [edx + edi]
db 066h,08Bh,088h ; mov cx, word ptr [eax + 0x8ce00e]
dd offset unk_8ce00e
db 066h,03h,04Ch,024h,014h ; add cx, word ptr [esp + 0x14]
db 066h,089h,088h ; mov word ptr [eax + 0x8ce020], cx
dd offset unk_8ce020
jmp short loc_579b60
loc_579b40:
db 066h,0C7h,080h ; mov word ptr [eax + 0x8ce01e], 0x140
dd offset unk_8ce01e
db 040h,01h
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 066h,0C7h,084h,03Ah ; mov word ptr [edx + edi + 0x8ce020], 0x82
dd offset unk_8ce020
db 082h,00h
loc_579b60:
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 08Ah,08Ch,07h ; mov cl, byte ptr [edi + eax + 0x8ce012]
dd offset unk_8ce012
db 080h,0F9h,01h ; cmp cl, 1
db 08Dh,094h,07h ; lea edx, [edi + eax + 0x8ce012]
dd offset unk_8ce012
db 0Fh,084h,0Fh,017h,00h,00h ; je 0x57b293
db 08Bh,04Ch,024h,010h ; mov ecx, dword ptr [esp + 0x10]
db 08Dh,0BCh,01h ; lea edi, [ecx + eax + 0x8ce013]
dd offset unk_8ce013
db 080h,03Fh,00h ; cmp byte ptr [edi], 0
db 0Fh,084h,0FBh,016h,00h,00h ; je 0x57b293
db 08Bh,05Ch,024h,010h ; mov ebx, dword ptr [esp + 0x10]
db 08Ah,08Ch,03h ; mov cl, byte ptr [ebx + eax + 0x8ce01b]
dd offset unk_8ce01b
db 080h,0F9h,01h ; cmp cl, 1
db 0C7h,044h,024h,020h,00h,00h,00h,00h ; mov dword ptr [esp + 0x20], 0
jl near ptr loc_579cd8
db 080h,0F9h,08h ; cmp cl, 8
jg near ptr loc_579cd8
db 06Ah,01h ; push 1
db 066h,0C7h,084h,03h ; mov word ptr [ebx + eax + 0x8ce01e], 0x50
dd offset unk_8ce01e
db 050h,00h
call near ptr _ZN5CFont14SetOrientationEh
db 08Bh,054h,024h,028h ; mov edx, dword ptr [esp + 0x28]
db 08Bh,04h,095h ; mov eax, dword ptr [edx*4 + 0xc16eb8]
dd offset _ZN19CGenericGameStorage8ms_SlotsE
db 083h,0C4h,04h ; add esp, 4
db 085h,0C0h ; test eax, eax
jne short loc_579c29
db 08Bh,0F2h ; mov esi, edx
db 04Eh ; dec esi
db 056h ; push esi
call near ptr _ZN19CGenericGameStorage18GetNameOfSavedGameEi
db 08Bh,0D8h ; mov ebx, eax
db 053h ; push ebx
db 089h,05Ch,024h,024h ; mov dword ptr [esp + 0x24], ebx
call near ptr _Z13GxtCharStrlenPKc
db 083h,0C4h,08h ; add esp, 8
db 03Dh,0FEh,00h,00h,00h ; cmp eax, 0xfe
jb short loc_579c1c
push offset gGxtString2
db 068h ; push 0x86550c
dd offset a___
call near ptr _Z14AsciiToGxtCharPKcPc
db 068h ; push 0xc1aed8
dd offset gGxtString2
db 053h ; push ebx
call near ptr _Z13GxtCharStrcatPcS_
db 083h,0C4h,010h ; add esp, 0x10
loc_579c1c:
db 056h ; push esi
call near ptr _Z23GetSavedGameDateAndTimei
db 083h,0C4h,04h ; add esp, 4
db 08Bh,0F0h ; mov esi, eax
jmp short loc_579c43
loc_579c29:
db 083h,0F8h,02h ; cmp eax, 2
jne short loc_579c50
db 068h ; push 0x865504
dd offset aFesz_cs
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
call near ptr _ZN5CText3GetEPKc
db 08Bh,0D8h ; mov ebx, eax
db 089h,05Ch,024h,01Ch ; mov dword ptr [esp + 0x1c], ebx
loc_579c43:
db 085h,0DBh ; test ebx, ebx
je short loc_579c50
db 080h,03Bh,00h ; cmp byte ptr [ebx], 0
jne near ptr loc_579d7e
loc_579c50:
db 08Bh,044h,024h,024h ; mov eax, dword ptr [esp + 0x24]
db 050h ; push eax
push offset aFem_slD
db 068h ; push 0xb71670
dd offset gString
call near ptr sprintf
db 06Ah,00h ; push 0
call near ptr _ZN5CFont14SetOrientationEh
db 0Fh,0BEh,08Dh,05Dh,01h,00h,00h ; movsx ecx, byte ptr [ebp + 0x15d]
db 08Bh,054h,024h,020h ; mov edx, dword ptr [esp + 0x20]
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 083h,0C4h,010h ; add esp, 0x10
db 066h,0C7h,084h,011h ; mov word ptr [ecx + edx + 0x8ce01e], 0x140
dd offset unk_8ce01e
db 040h,01h
db 068h ; push 0xb71670
dd offset gString
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
call near ptr _ZN5CText3GetEPKc
db 08Bh,0D8h ; mov ebx, eax
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
db 089h,05Ch,024h,01Ch ; mov dword ptr [esp + 0x1c], ebx
jne short loc_579cbe
db 0D9h,05h ; fld dword ptr [0x858a10]
dd offset unk_858a10
call near ptr __ftol2
db 089h,044h,024h,020h ; mov dword ptr [esp + 0x20], eax
jmp near ptr loc_579d7e
loc_579cbe:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x858620]
dd offset unk_858620
call near ptr __ftol2
db 089h,044h,024h,020h ; mov dword ptr [esp + 0x20], eax
jmp near ptr loc_579d7e
loc_579cd8:
db 080h,0F9h,09h ; cmp cl, 9
jne short loc_579d50
db 08Bh,044h,024h,024h ; mov eax, dword ptr [esp + 0x24]
db 069h,0C0h,05h,01h,00h,00h ; imul eax, eax, 0x105
db 08Ah,08Ch,028h,057h,0FFh,0FFh,0FFh ; mov cl, byte ptr [eax + ebp - 0xa9]
db 03h,0C5h ; add eax, ebp
db 084h,0C9h ; test cl, cl
jbe short loc_579d27
db 05h,058h,0FFh,0FFh,0FFh ; add eax, 0xffffff58
db 068h ; push 0xc1b100
dd offset gGxtString
db 050h ; push eax
call near ptr _Z14AsciiToGxtCharPKcPc
db 0Fh,0BEh,08Dh,05Dh,01h,00h,00h ; movsx ecx, byte ptr [ebp + 0x15d]
db 08Bh,054h,024h,018h ; mov edx, dword ptr [esp + 0x18]
db 083h,0C4h,08h ; add esp, 8
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 0BBh ; mov ebx, 0xc1b100
dd offset gGxtString
db 0C6h,084h,011h ; mov byte ptr [ecx + edx + 0x8ce012], 0xb
dd offset unk_8ce012
db 0Bh
jmp short loc_579d7a
loc_579d27:
db 08Bh,04Ch,024h,010h ; mov ecx, dword ptr [esp + 0x10]
db 0C6h,02h,014h ; mov byte ptr [edx], 0x14
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 066h,08Bh,094h,08h ; mov dx, word ptr [eax + ecx + 0x8ce00e]
dd offset unk_8ce00e
db 033h,0DBh ; xor ebx, ebx
db 03h,0C1h ; add eax, ecx
db 066h,089h,090h ; mov word ptr [eax + 0x8ce020], dx
dd offset unk_8ce020
jmp short loc_579d7a
loc_579d50:
db 080h,0F9h,0Ah ; cmp cl, 0xa
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
jne short loc_579d72
db 08Ah,085h,0D0h,00h,00h,00h ; mov al, byte ptr [ebp + 0xd0]
db 084h,0C0h ; test al, al
jne short loc_579d6b
db 068h ; push 0x8654f0
dd offset aFec_mou
jmp short loc_579d73
loc_579d6b:
db 068h ; push 0x8654e8
dd offset aFej_tit
jmp short loc_579d73
loc_579d72:
db 057h ; push edi
loc_579d73:
call near ptr _ZN5CText3GetEPKc
db 08Bh,0D8h ; mov ebx, eax
loc_579d7a:
db 089h,05Ch,024h,01Ch ; mov dword ptr [esp + 0x1c], ebx
loc_579d7e:
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 08Bh,04Ch,024h,010h ; mov ecx, dword ptr [esp + 0x10]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 0Fh,0B6h,084h,08h ; movzx eax, byte ptr [eax + ecx + 0x8ce012]
dd offset unk_8ce012
db 083h,0C0h,0E8h ; add eax, -0x18
db 083h,0F8h,029h ; cmp eax, 0x29
db 0Fh,087h,0C5h,03h,00h,00h ; ja 0x57a168
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x57b380]
dd offset loc_57b380
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x57b310]
dd offset loc_57b310
loc_579db1:
db 08Ah,045h,04Dh ; mov al, byte ptr [ebp + 0x4d]
db 0E9h,0E4h,01h,00h,00h ; jmp 0x579f9d
loc_579db9:
db 08Ah,045h,051h ; mov al, byte ptr [ebp + 0x51]
db 0E9h,0DCh,01h,00h,00h ; jmp 0x579f9d
loc_579dc1:
db 033h,0C0h ; xor eax, eax
db 08Ah,045h,052h ; mov al, byte ptr [ebp + 0x52]
db 0B9h ; mov ecx, 0xb6bc90
dd offset AudioEngine
db 050h ; push eax
call near ptr _ZN12CAudioEngine19GetRadioStationNameEa
db 0E9h,090h,03h,00h,00h ; jmp 0x57a166
loc_579dd6:
db 08Ah,045h,04Ah ; mov al, byte ptr [ebp + 0x4a]
db 0E9h,0BFh,01h,00h,00h ; jmp 0x579f9d
loc_579dde:
db 08Ah,045h,044h ; mov al, byte ptr [ebp + 0x44]
db 0E9h,0B7h,01h,00h,00h ; jmp 0x579f9d
loc_579de6:
db 08Ah,045h,04Bh ; mov al, byte ptr [ebp + 0x4b]
db 0E9h,0AFh,01h,00h,00h ; jmp 0x579f9d
loc_579dee:
db 0Fh,0BEh,085h,084h,00h,00h,00h ; movsx eax, byte ptr [ebp + 0x84]
db 083h,0F8h,04h ; cmp eax, 4
db 0Fh,087h,06Ah,03h,00h,00h ; ja 0x57a168
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57b3ac]
dd offset loc_57b3ac
loc_579e05:
db 068h ; push 0x8654e0
dd offset aFel_eng
db 0E9h,04Dh,03h,00h,00h ; jmp 0x57a15c
loc_579e0f:
db 068h ; push 0x8654d8
dd offset aFel_fre
db 0E9h,043h,03h,00h,00h ; jmp 0x57a15c
loc_579e19:
db 068h ; push 0x8654d0
dd offset aFel_ger
db 0E9h,039h,03h,00h,00h ; jmp 0x57a15c
loc_579e23:
db 068h ; push 0x8654c8
dd offset aFel_ita
db 0E9h,02Fh,03h,00h,00h ; jmp 0x57a15c
loc_579e2d:
db 068h ; push 0x8654c0
dd offset aFel_spa
db 0E9h,025h,03h,00h,00h ; jmp 0x57a15c
loc_579e37:
db 08Bh,045h,024h ; mov eax, dword ptr [ebp + 0x24]
db 083h,0E8h,00h ; sub eax, 0
je short loc_579e5d
db 048h ; dec eax
je short loc_579e53
db 048h ; dec eax
db 0Fh,085h,01Fh,03h,00h,00h ; jne 0x57a168
db 068h ; push 0x8653a4
dd offset aFem_off
db 0E9h,09h,03h,00h,00h ; jmp 0x57a15c
loc_579e53:
db 068h ; push 0x8654b8
dd offset aFed_rdb
db 0E9h,0FFh,02h,00h,00h ; jmp 0x57a15c
loc_579e5d:
db 068h ; push 0x8654b0
dd offset aFed_rdm
db 0E9h,0F5h,02h,00h,00h ; jmp 0x57a15c
loc_579e67:
db 08Ah,045h,021h ; mov al, byte ptr [ebp + 0x21]
db 0E9h,02Eh,01h,00h,00h ; jmp 0x579f9d
loc_579e6f:
db 08Ah,085h,0E8h,00h,00h,00h ; mov al, byte ptr [ebp + 0xe8]
db 0E9h,023h,01h,00h,00h ; jmp 0x579f9d
loc_579e7a:
db 0Fh,0BEh,085h,0B0h,00h,00h,00h ; movsx eax, byte ptr [ebp + 0xb0]
db 083h,0E8h,00h ; sub eax, 0
je short loc_579ea4
db 048h ; dec eax
je short loc_579e9a
db 048h ; dec eax
db 0Fh,085h,0D8h,02h,00h,00h ; jne 0x57a168
db 068h ; push 0x8654a8
dd offset aFea_pr3
db 0E9h,0C2h,02h,00h,00h ; jmp 0x57a15c
loc_579e9a:
db 068h ; push 0x8654a0
dd offset aFea_pr2
db 0E9h,0B8h,02h,00h,00h ; jmp 0x57a15c
loc_579ea4:
db 068h ; push 0x865498
dd offset aFea_pr1
db 0E9h,0AEh,02h,00h,00h ; jmp 0x57a15c
loc_579eae:
db 0B9h ; mov ecx, 0xa9ae00
dd offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
db 083h,0F8h,03h ; cmp eax, 3
db 0Fh,087h,0A7h,02h,00h,00h ; ja 0x57a168
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57b3c0]
dd offset loc_57b3c0
loc_579ec8:
db 068h ; push 0x865490
dd offset aFed_fxl
jmp near ptr loc_57a15c
loc_579ed2:
db 068h ; push 0x865488
dd offset aFed_fxm
jmp near ptr loc_57a15c
loc_579edc:
db 068h ; push 0x865480
dd offset aFed_fxh
jmp near ptr loc_57a15c
loc_579ee6:
db 068h ; push 0x865478
dd offset aFed_fxv
jmp near ptr loc_57a15c
loc_579ef0:
db 08Ah,045h,04Ch ; mov al, byte ptr [ebp + 0x4c]
jmp near ptr loc_579f9d
loc_579ef8:
db 08Ah,085h,0C4h,00h,00h,00h ; mov al, byte ptr [ebp + 0xc4]
db 084h,0C0h ; test al, al
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
je short loc_579f0e
db 068h ; push 0x86539c
dd offset aFem_on
jmp short loc_579f13
loc_579f0e:
db 068h ; push 0x8653a4
dd offset aFem_off
loc_579f13:
call near ptr _ZN5CText3GetEPKc
db 08Bh,0F0h ; mov esi, eax
db 08Ah,085h,0E9h,00h,00h,00h ; mov al, byte ptr [ebp + 0xe9]
db 084h,0C0h ; test al, al
jne near ptr loc_57a168
db 068h,0FFh,00h,00h,00h ; push 0xff
db 06Ah,02Fh ; push 0x2f
db 06Ah,01Eh ; push 0x1e
db 06Ah,0Eh ; push 0xe
db 08Dh,08Ch,024h,0FCh,00h,00h,00h ; lea ecx, [esp + 0xfc]
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,08h ; mov ecx, dword ptr [eax]
db 051h ; push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
db 083h,0C4h,04h ; add esp, 4
jmp near ptr loc_57a168
loc_579f4f:
db 08Ah,085h,0C5h,00h,00h,00h ; mov al, byte ptr [ebp + 0xc5]
jmp short loc_579f9d
loc_579f57:
db 0A0h ; mov al, byte ptr [0xba6745]
dd offset _mouseInvertY
db 084h,0C0h ; test al, al
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
je short loc_579fa6
loc_579f65:
db 068h ; push 0x8653a4
dd offset aFem_off
jmp near ptr loc_57a161
loc_579f6f:
db 08Ah,085h,0B1h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb1]
jmp short loc_579f9d
loc_579f77:
db 08Ah,085h,0B2h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb2]
jmp short loc_579f9d
loc_579f7f:
db 08Ah,085h,0B3h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb3]
jmp short loc_579f9d
loc_579f87:
db 08Ah,085h,0B4h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb4]
jmp short loc_579f9d
loc_579f8f:
db 08Ah,085h,0B5h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb5]
jmp short loc_579f9d
loc_579f97:
db 08Ah,085h,0B6h,00h,00h,00h ; mov al, byte ptr [ebp + 0xb6]
loc_579f9d:
db 084h,0C0h ; test al, al
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
je short loc_579f65
loc_579fa6:
db 068h ; push 0x86539c
dd offset aFem_on
jmp near ptr loc_57a161
loc_579fb0:
db 0A0h ; mov al, byte ptr [0xc1cc02]
dd offset _ZN8CVehicle22m_bEnableMouseSteeringE
db 084h,0C0h ; test al, al
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
je short loc_579fc5
db 068h ; push 0x86539c
dd offset aFem_on
jmp short loc_579fca
loc_579fc5:
db 068h ; push 0x8653a4
dd offset aFem_off
loc_579fca:
call near ptr _ZN5CText3GetEPKc
db 08Bh,0F0h ; mov esi, eax
db 080h,0BDh,0D0h,00h,00h,00h,01h ; cmp byte ptr [ebp + 0xd0], 1
jne near ptr loc_57a168
db 068h,0FFh,00h,00h,00h ; push 0xff
db 06Ah,02Fh ; push 0x2f
db 06Ah,01Eh ; push 0x1e
db 06Ah,0Eh ; push 0xe
db 08Dh,08Ch,024h,0E4h,00h,00h,00h ; lea ecx, [esp + 0xe4]
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,010h ; mov edx, dword ptr [eax]
db 052h ; push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
db 083h,0C4h,04h ; add esp, 4
jmp near ptr loc_57a168
loc_57a005:
db 0A0h ; mov al, byte ptr [0xc1cc03]
dd offset _ZN8CVehicle20m_bEnableMouseFlyingE
db 084h,0C0h ; test al, al
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
je short loc_57a01a
db 068h ; push 0x86539c
dd offset aFem_on
jmp short loc_57a01f
loc_57a01a:
db 068h ; push 0x8653a4
dd offset aFem_off
loc_57a01f:
call near ptr _ZN5CText3GetEPKc
db 08Bh,0F0h ; mov esi, eax
db 080h,0BDh,0D0h,00h,00h,00h,01h ; cmp byte ptr [ebp + 0xd0], 1
jne near ptr loc_57a168
db 068h,0FFh,00h,00h,00h ; push 0xff
db 06Ah,02Fh ; push 0x2f
db 06Ah,01Eh ; push 0x1e
db 06Ah,0Eh ; push 0xe
db 08Dh,08Ch,024h,0E8h,00h,00h,00h ; lea ecx, [esp + 0xe8]
call near ptr _ZN5CRGBAC2Ehhhh
db 08Bh,00h ; mov eax, dword ptr [eax]
db 050h ; push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
db 083h,0C4h,04h ; add esp, 4
jmp near ptr loc_57a168
loc_57a05a:
call near ptr GetVideoModeStringArray_
db 08Bh,095h,0D8h,00h,00h,00h ; mov edx, dword ptr [ebp + 0xd8]
db 08Bh,04h,090h ; mov eax, dword ptr [eax + edx*4]
db 08Dh,08Ch,024h,0F0h,00h,00h,00h ; lea ecx, [esp + 0xf0]
db 051h ; push ecx
db 050h ; push eax
call near ptr _Z14AsciiToGxtCharPKcPc
db 08Ah,08Ch,024h,0F8h,00h,00h,00h ; mov cl, byte ptr [esp + 0xf8]
db 083h,0C4h,08h ; add esp, 8
db 033h,0C0h ; xor eax, eax
db 084h,0C9h ; test cl, cl
je short loc_57a0c7
loc_57a086:
db 080h,0BCh,04h,0F0h,00h,00h,00h,028h ; cmp byte ptr [esp + eax + 0xf0], 0x28
je short loc_57a0a8
db 08Ah,08Ch,04h,0F1h,00h,00h,00h ; mov cl, byte ptr [esp + eax + 0xf1]
db 040h ; inc eax
db 084h,0C9h ; test cl, cl
jne short loc_57a086
db 08Dh,0B4h,024h,0F0h,00h,00h,00h ; lea esi, [esp + 0xf0]
jmp near ptr loc_57a168
loc_57a0a8:
db 085h,0C0h ; test eax, eax
jle short loc_57a0bf
db 08Dh,08Ch,024h,0F0h,00h,00h,00h ; lea ecx, [esp + 0xf0]
db 049h ; dec ecx
loc_57a0b4:
db 080h,03Ch,01h,020h ; cmp byte ptr [ecx + eax], 0x20
jne short loc_57a0bf
db 048h ; dec eax
db 085h,0C0h ; test eax, eax
jg short loc_57a0b4
loc_57a0bf:
db 0C6h,084h,04h,0F0h,00h,00h,00h,00h ; mov byte ptr [esp + eax + 0xf0], 0
loc_57a0c7:
db 08Dh,0B4h,024h,0F0h,00h,00h,00h ; lea esi, [esp + 0xf0]
jmp near ptr loc_57a168
loc_57a0d3:
db 06Ah,00h ; push 0
db 06Ah,01h ; push 1
db 06Ah,064h ; push 0x64
call near ptr _ZN10CMemoryMgr6CallocEjj
db 08Bh,0F8h ; mov edi, eax
db 08Bh,085h,0CCh,00h,00h,00h ; mov eax, dword ptr [ebp + 0xcc]
db 083h,0C4h,0Ch ; add esp, 0xc
db 083h,0F8h,01h ; cmp eax, 1
jle short loc_57a125
db 08Bh,0Dh ; mov ecx, dword ptr [0xc97b24]
dd offset _RwEngineInstance
db 048h ; dec eax
db 050h ; push eax
db 068h ; push 0x859508
dd offset aD
db 057h ; push edi
call dword ptr [ecx + 0F0h]
db 08Dh,094h,024h,0FCh,00h,00h,00h ; lea edx, [esp + 0xfc]
db 052h ; push edx
db 057h ; push edi
call near ptr _Z14AsciiToGxtCharPKcPc
db 083h,0C4h,014h ; add esp, 0x14
db 057h ; push edi
db 08Dh,0B4h,024h,0F4h,00h,00h,00h ; lea esi, [esp + 0xf4]
call near ptr _ZN10CMemoryMgr4FreeEPv
db 083h,0C4h,04h ; add esp, 4
jmp short loc_57a168
loc_57a125:
db 068h ; push 0x8653a4
dd offset aFem_off
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
call near ptr _ZN5CText3GetEPKc
db 057h ; push edi
db 08Bh,0F0h ; mov esi, eax
call near ptr _ZN10CMemoryMgr4FreeEPv
db 083h,0C4h,04h ; add esp, 4
jmp short loc_57a168
loc_57a141:
db 0Fh,0BEh,085h,0D0h,00h,00h,00h ; movsx eax, byte ptr [ebp + 0xd0]
db 083h,0E8h,00h ; sub eax, 0
je short loc_57a157
db 048h ; dec eax
jne short loc_57a168
db 068h ; push 0x865470
dd offset aFet_ccn
jmp short loc_57a15c
loc_57a157:
db 068h ; push 0x865468
dd offset aFet_scn
loc_57a15c:
db 0B9h ; mov ecx, 0xc1b340
dd offset TheText
loc_57a161:
call near ptr _ZN5CText3GetEPKc
loc_57a166:
db 08Bh,0F0h ; mov esi, eax
loc_57a168:
db 085h,0DBh ; test ebx, ebx
db 0BFh,0C0h,01h,00h,00h ; mov edi, 0x1c0
je near ptr loc_57a202
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 08Bh,04Ch,024h,010h ; mov ecx, dword ptr [esp + 0x10]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 0Fh,0BFh,094h,08h ; movsx edx, word ptr [eax + ecx + 0x8ce020]
dd offset unk_8ce020
db 03h,0C1h ; add eax, ecx
db 039h,03Dh ; cmp dword ptr [0xc17048], edi
dd offset unk_c17048
db 089h,054h,024h,014h ; mov dword ptr [esp + 0x14], edx
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
jne short loc_57a1a6
db 0D9h,05Ch,024h,034h ; fstp dword ptr [esp + 0x34]
jmp short loc_57a1ba
loc_57a1a6:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0C9h ; fmul st(1)
db 0D8h,0Dh ; fmul dword ptr [0x859524]
dd offset unk_859524
db 0D9h,05Ch,024h,034h ; fstp dword ptr [esp + 0x34]
db 0DDh,0D8h ; fstp st(0)
loc_57a1ba:
db 0Fh,0BFh,080h ; movsx eax, word ptr [eax + 0x8ce01e]
dd offset unk_8ce01e
db 089h,044h,024h,014h ; mov dword ptr [esp + 0x14], eax
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
jne short loc_57a1db
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
jmp short loc_57a1ef
loc_57a1db:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0C9h ; fmul st(1)
db 0D8h,0Dh ; fmul dword ptr [0x859520]
dd offset unk_859520
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
db 0DDh,0D8h ; fstp st(0)
loc_57a1ef:
db 08Bh,04Ch,024h,034h ; mov ecx, dword ptr [esp + 0x34]
db 08Bh,054h,024h,014h ; mov edx, dword ptr [esp + 0x14]
db 053h ; push ebx
db 051h ; push ecx
db 052h ; push edx
call near ptr _ZN5CFont11PrintStringEffPc
db 083h,0C4h,0Ch ; add esp, 0xc
loc_57a202:
db 085h,0F6h ; test esi, esi
je near ptr loc_57a40d
db 06Ah,02h ; push 2
call near ptr _ZN5CFont12SetFontStyleEh
db 06Ah,01h ; push 1
call near ptr _ZN5CFont7SetEdgeEa
db 06Ah,02h ; push 2
call near ptr _ZN5CFont14SetOrientationEh
db 08Ah,08Dh,05Dh,01h,00h,00h ; mov cl, byte ptr [ebp + 0x15d]
db 08Bh,054h,024h,01Ch ; mov edx, dword ptr [esp + 0x1c]
db 0Fh,0BEh,0C1h ; movsx eax, cl
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 08Ah,084h,010h ; mov al, byte ptr [eax + edx + 0x8ce01b]
dd offset unk_8ce01b
db 083h,0C4h,0Ch ; add esp, 0xc
db 03Ch,01h ; cmp al, 1
jl short loc_57a2b4
db 03Ch,08h ; cmp al, 8
jg short loc_57a2b4
db 039h,03Dh ; cmp dword ptr [0xc17048], edi
dd offset unk_c17048
jne short loc_57a259
db 0C7h,084h,024h,0B0h,00h,00h,00h,033h,033h,073h,03Fh ; mov dword ptr [esp + 0xb0], 0x3f733333
jmp short loc_57a26c
loc_57a259:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0Dh ; fmul dword ptr [0x865514]
dd offset unk_865514
db 0D9h,09Ch,024h,0B0h,00h,00h,00h ; fstp dword ptr [esp + 0xb0]
loc_57a26c:
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
jne short loc_57a292
db 08Bh,084h,024h,0B0h,00h,00h,00h ; mov eax, dword ptr [esp + 0xb0]
db 0C7h,044h,024h,048h,033h,033h,0B3h,03Eh ; mov dword ptr [esp + 0x48], 0x3eb33333
db 08Bh,04Ch,024h,048h ; mov ecx, dword ptr [esp + 0x48]
db 050h ; push eax
db 051h ; push ecx
jmp near ptr loc_57a385
loc_57a292:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 08Bh,084h,024h,0B0h,00h,00h,00h ; mov eax, dword ptr [esp + 0xb0]
db 050h ; push eax
db 0D8h,0Dh ; fmul dword ptr [0x865464]
dd offset unk_865464
db 0D9h,05Ch,024h,04Ch ; fstp dword ptr [esp + 0x4c]
db 08Bh,04Ch,024h,04Ch ; mov ecx, dword ptr [esp + 0x4c]
db 051h ; push ecx
jmp near ptr loc_57a385
loc_57a2b4:
db 080h,0F9h,03h ; cmp cl, 3
jne short loc_57a32a
db 083h,07Ch,024h,024h,05h ; cmp dword ptr [esp + 0x24], 5
jne short loc_57a32a
db 039h,03Dh ; cmp dword ptr [0xc17048], edi
dd offset unk_c17048
jne short loc_57a2d5
db 0C7h,084h,024h,098h,00h,00h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp + 0x98], 0x3f800000
jmp short loc_57a2e8
loc_57a2d5:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0Dh ; fmul dword ptr [0x859524]
dd offset unk_859524
db 0D9h,09Ch,024h,098h,00h,00h,00h ; fstp dword ptr [esp + 0x98]
loc_57a2e8:
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
jne short loc_57a30b
db 08Bh,094h,024h,098h,00h,00h,00h ; mov edx, dword ptr [esp + 0x98]
db 0C7h,044h,024h,050h,029h,05Ch,0Fh,03Fh ; mov dword ptr [esp + 0x50], 0x3f0f5c29
db 08Bh,044h,024h,050h ; mov eax, dword ptr [esp + 0x50]
db 052h ; push edx
db 050h ; push eax
jmp short loc_57a385
loc_57a30b:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 08Bh,094h,024h,098h,00h,00h,00h ; mov edx, dword ptr [esp + 0x98]
db 052h ; push edx
db 0D8h,0Dh ; fmul dword ptr [0x8652a8]
dd offset unk_8652a8
db 0D9h,05Ch,024h,054h ; fstp dword ptr [esp + 0x54]
db 08Bh,044h,024h,054h ; mov eax, dword ptr [esp + 0x54]
db 050h ; push eax
jmp short loc_57a385
loc_57a32a:
db 039h,03Dh ; cmp dword ptr [0xc17048], edi
dd offset unk_c17048
jne short loc_57a33f
db 0C7h,084h,024h,0B8h,00h,00h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp + 0xb8], 0x3f800000
jmp short loc_57a352
loc_57a33f:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0Dh ; fmul dword ptr [0x859524]
dd offset unk_859524
db 0D9h,09Ch,024h,0B8h,00h,00h,00h ; fstp dword ptr [esp + 0xb8]
loc_57a352:
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
jne short loc_57a368
db 0C7h,044h,024h,058h,033h,033h,033h,03Fh ; mov dword ptr [esp + 0x58], 0x3f333333
jmp short loc_57a378
loc_57a368:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865434]
dd offset unk_865434
db 0D9h,05Ch,024h,058h ; fstp dword ptr [esp + 0x58]
loc_57a378:
db 08Bh,08Ch,024h,0B8h,00h,00h,00h ; mov ecx, dword ptr [esp + 0xb8]
db 08Bh,054h,024h,058h ; mov edx, dword ptr [esp + 0x58]
db 051h ; push ecx
db 052h ; push edx
loc_57a385:
call near ptr _ZN5CFont8SetScaleEf
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 08Bh,04Ch,024h,018h ; mov ecx, dword ptr [esp + 0x18]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 0Fh,0BFh,094h,08h ; movsx edx, word ptr [eax + ecx + 0x8ce020]
dd offset unk_8ce020
db 0A1h ; mov eax, dword ptr [0xc17048]
dd offset unk_c17048
db 083h,0C4h,08h ; add esp, 8
db 03Bh,0C7h ; cmp eax, edi
db 089h,054h,024h,014h ; mov dword ptr [esp + 0x14], edx
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
jne short loc_57a3bd
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
jmp short loc_57a3d1
loc_57a3bd:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0C9h ; fmul st(1)
db 0D8h,0Dh ; fmul dword ptr [0x859524]
dd offset unk_859524
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
db 0DDh,0D8h ; fstp st(0)
loc_57a3d1:
db 081h,03Dh ; cmp dword ptr [0xc17044], 0x280
dd offset unk_c17044
db 080h,02h,00h,00h
jne short loc_57a3e5
db 0D9h,05h ; fld dword ptr [0x858a10]
dd offset unk_858a10
jmp short loc_57a3f1
loc_57a3e5:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x858620]
dd offset unk_858620
loc_57a3f1:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 08Bh,044h,024h,014h ; mov eax, dword ptr [esp + 0x14]
db 056h ; push esi
db 050h ; push eax
db 0D8h,0E1h ; fsub st(1)
db 051h ; push ecx
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 0DDh,0D8h ; fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
db 083h,0C4h,0Ch ; add esp, 0xc
loc_57a40d:
db 085h,0DBh ; test ebx, ebx
je near ptr loc_57a5f1
db 08Bh,04Ch,024h,024h ; mov ecx, dword ptr [esp + 0x24]
db 03Bh,04Dh,054h ; cmp ecx, dword ptr [ebp + 0x54]
jne near ptr loc_57a5f1
db 08Ah,085h,05Dh,01h,00h,00h ; mov al, byte ptr [ebp + 0x15d]
db 03Ch,05h ; cmp al, 5
je near ptr loc_57a5f1
db 03Ch,02h ; cmp al, 2
je near ptr loc_57a5f1
db 066h,083h,07Ch,024h,020h,00h ; cmp word ptr [esp + 0x20], 0
jne near ptr loc_57a50c
db 0Fh,0BEh,0D0h ; movsx edx, al
db 08Bh,044h,024h,010h ; mov eax, dword ptr [esp + 0x10]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 0Fh,0BEh,08Ch,010h ; movsx ecx, byte ptr [eax + edx + 0x8ce022]
dd offset unk_8ce022
db 03h,0C2h ; add eax, edx
db 049h ; dec ecx
db 068h,00h,00h,020h,042h ; push 0x42200000
je short loc_57a4d7
db 049h ; dec ecx
je short loc_57a4af
db 0Fh,0BFh,088h ; movsx ecx, word ptr [eax + 0x8ce01e]
dd offset unk_8ce01e
db 089h,04Ch,024h,018h ; mov dword ptr [esp + 0x18], ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x859520]
dd offset unk_859520
db 0DEh,0C9h ; fmulp st(1)
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,014h ; fsubr dword ptr [esp + 0x14]
db 06Ah,00h ; push 0
db 06Ah,01h ; push 1
db 053h ; push ebx
db 0D9h,05Ch,024h,020h ; fstp dword ptr [esp + 0x20]
call near ptr _ZN5CFont14GetStringWidthEPthh
db 0D8h,0Dh ; fmul dword ptr [0x858b8c]
dd offset unk_858b8c
db 083h,0C4h,0Ch ; add esp, 0xc
db 0D8h,06Ch,024h,014h ; fsubr dword ptr [esp + 0x14]
jmp short loc_57a503
loc_57a4af:
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0Fh,0BFh,090h ; movsx edx, word ptr [eax + 0x8ce01e]
dd offset unk_8ce01e
db 089h,054h,024h,014h ; mov dword ptr [esp + 0x14], edx
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x859520]
dd offset unk_859520
db 0DEh,0C9h ; fmulp st(1)
db 0DEh,0C1h ; faddp st(1)
jmp short loc_57a503
loc_57a4d7:
db 0Fh,0BFh,080h ; movsx eax, word ptr [eax + 0x8ce01e]
dd offset unk_8ce01e
db 089h,044h,024h,018h ; mov dword ptr [esp + 0x18], eax
db 08Bh,0CDh ; mov ecx, ebp
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x859520]
dd offset unk_859520
db 0DEh,0C9h ; fmulp st(1)
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,014h ; fsubr dword ptr [esp + 0x14]
loc_57a503:
call near ptr __ftol2
db 089h,044h,024h,020h ; mov dword ptr [esp + 0x20], eax
loc_57a50c:
db 08Ah,045h,078h ; mov al, byte ptr [ebp + 0x78]
db 084h,0C0h ; test al, al
je near ptr loc_57a5f1
db 08Ah,085h,05Dh,01h,00h,00h ; mov al, byte ptr [ebp + 0x15d]
db 03Ch,0Dh ; cmp al, 0xd
je near ptr loc_57a5f1
db 03Ch,0Eh ; cmp al, 0xe
je near ptr loc_57a5f1
db 03Ch,012h ; cmp al, 0x12
je near ptr loc_57a5f1
db 0Fh,0BFh,04Ch,024h,020h ; movsx ecx, word ptr [esp + 0x20]
db 0Fh,0BEh,0D0h ; movsx edx, al
db 08Bh,044h,024h,010h ; mov eax, dword ptr [esp + 0x10]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 089h,04Ch,024h,014h ; mov dword ptr [esp + 0x14], ecx
db 0Fh,0BFh,08Ch,02h ; movsx ecx, word ptr [edx + eax + 0x8ce020]
dd offset unk_8ce020
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
db 089h,04Ch,024h,014h ; mov dword ptr [esp + 0x14], ecx
db 068h,00h,00h,0A0h,040h ; push 0x40a00000
db 0D9h,054h,024h,038h ; fst dword ptr [esp + 0x38]
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,09Ch,024h,0C4h,00h,00h,00h ; fstp dword ptr [esp + 0xc4]
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D8h,0Dh ; fmul dword ptr [0x859524]
dd offset unk_859524
db 0DEh,0C9h ; fmulp st(1)
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,014h ; fsubr dword ptr [esp + 0x14]
db 068h,00h,00h,00h,042h ; push 0x42000000
db 0D9h,09Ch,024h,0D0h,00h,00h,00h ; fstp dword ptr [esp + 0xd0]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,034h ; fadd dword ptr [esp + 0x34]
db 068h,00h,00h,03Ch,042h ; push 0x423c0000
db 0D9h,09Ch,024h,0CCh,00h,00h,00h ; fstp dword ptr [esp + 0xcc]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,014h ; fadd dword ptr [esp + 0x14]
push 0FFh
push 0FFh
db 068h,0FFh,00h,00h,00h ; push 0xff
db 0D9h,09Ch,024h,0D0h,00h,00h,00h ; fstp dword ptr [esp + 0xd0]
db 068h,0FFh,00h,00h,00h ; push 0xff
db 08Dh,08Ch,024h,0F0h,00h,00h,00h ; lea ecx, [esp + 0xf0]
call near ptr _ZN5CRGBAC2Ehhhh
db 050h ; push eax
db 08Dh,094h,024h,0C4h,00h,00h,00h ; lea edx, [esp + 0xc4]
db 052h ; push edx
db 08Dh,08Dh,0F8h,00h,00h,00h ; lea ecx, [ebp + 0xf8]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
loc_57a5f1:
db 08Bh,085h,0D8h,00h,00h,00h ; mov eax, dword ptr [ebp + 0xd8]
db 03Bh,085h,0D4h,00h,00h,00h ; cmp eax, dword ptr [ebp + 0xd4]
jne short loc_57a639
db 0Fh,0BEh,08Dh,05Dh,01h,00h,00h ; movsx ecx, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 08Dh,014h,0C0h ; lea edx, [eax + eax*8]
db 08Dh,0B4h,051h ; lea esi, [ecx + edx*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x86545c
dd offset aFed_res
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0C0h ; xor eax, eax
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
jne short loc_57a639
db 083h,0BDh,018h,01Bh,00h,00h,01h ; cmp dword ptr [ebp + 0x1b18], 1
jne short loc_57a639
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager15ResetHelperTextEv
loc_57a639:
db 08Bh,08Dh,0CCh,00h,00h,00h ; mov ecx, dword ptr [ebp + 0xcc]
db 03Bh,08Dh,0C8h,00h,00h,00h ; cmp ecx, dword ptr [ebp + 0xc8]
jne short loc_57a681
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 08Dh,04h,0C0h ; lea eax, [eax + eax*8]
db 08Dh,0B4h,042h ; lea esi, [edx + eax*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x865454
dd offset aFed_aas
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0D2h ; xor edx, edx
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
jne short loc_57a681
db 083h,0BDh,018h,01Bh,00h,00h,01h ; cmp dword ptr [ebp + 0x1b18], 1
jne short loc_57a681
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager15ResetHelperTextEv
loc_57a681:
db 08Bh,085h,0D8h,00h,00h,00h ; mov eax, dword ptr [ebp + 0xd8]
db 03Bh,085h,0D4h,00h,00h,00h ; cmp eax, dword ptr [ebp + 0xd4]
je short loc_57a6c2
db 0Fh,0BEh,08Dh,05Dh,01h,00h,00h ; movsx ecx, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 08Dh,014h,0C0h ; lea edx, [eax + eax*8]
db 08Dh,0B4h,051h ; lea esi, [ecx + edx*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x86545c
dd offset aFed_res
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0C0h ; xor eax, eax
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
jne short loc_57a6c2
db 06Ah,01h ; push 1
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13SetHelperTextEi
loc_57a6c2:
db 08Bh,08Dh,0CCh,00h,00h,00h ; mov ecx, dword ptr [ebp + 0xcc]
db 03Bh,08Dh,0C8h,00h,00h,00h ; cmp ecx, dword ptr [ebp + 0xc8]
je short loc_57a703
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 08Dh,04h,0C0h ; lea eax, [eax + eax*8]
db 08Dh,0B4h,042h ; lea esi, [edx + eax*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x865454
dd offset aFed_aas
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0D2h ; xor edx, edx
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
jne short loc_57a703
db 06Ah,01h ; push 1
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13SetHelperTextEi
loc_57a703:
db 08Bh,09Dh,0C8h,00h,00h,00h ; mov ebx, dword ptr [ebp + 0xc8]
db 039h,09Dh,0CCh,00h,00h,00h ; cmp dword ptr [ebp + 0xcc], ebx
je short loc_57a756
db 08Ah,095h,05Dh,01h,00h,00h ; mov dl, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 0Fh,0BEh,0CAh ; movsx ecx, dl
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 08Dh,04h,0C0h ; lea eax, [eax + eax*8]
db 08Dh,0B4h,041h ; lea esi, [ecx + eax*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x865454
dd offset aFed_aas
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0C0h ; xor eax, eax
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
je short loc_57a756
db 080h,0FAh,04h ; cmp dl, 4
je short loc_57a747
db 080h,0FAh,01Bh ; cmp dl, 0x1b
jne short loc_57a756
loc_57a747:
db 06Ah,03h ; push 3
db 08Bh,0CDh ; mov ecx, ebp
db 089h,09Dh,0CCh,00h,00h,00h ; mov dword ptr [ebp + 0xcc], ebx
call near ptr _ZN12CMenuManager13SetHelperTextEi
loc_57a756:
db 08Bh,09Dh,0D4h,00h,00h,00h ; mov ebx, dword ptr [ebp + 0xd4]
db 039h,09Dh,0D8h,00h,00h,00h ; cmp dword ptr [ebp + 0xd8], ebx
je short loc_57a7a9
db 08Ah,095h,05Dh,01h,00h,00h ; mov dl, byte ptr [ebp + 0x15d]
db 08Bh,045h,054h ; mov eax, dword ptr [ebp + 0x54]
db 0Fh,0BEh,0CAh ; movsx ecx, dl
db 069h,0C9h,0E2h,00h,00h,00h ; imul ecx, ecx, 0xe2
db 08Dh,04h,0C0h ; lea eax, [eax + eax*8]
db 08Dh,0B4h,041h ; lea esi, [ecx + eax*2 + 0x8ce013]
dd offset unk_8ce013
db 0BFh ; mov edi, 0x86545c
dd offset aFed_res
db 0B9h,08h,00h,00h,00h ; mov ecx, 8
db 033h,0C0h ; xor eax, eax
db 0F3h,0A6h ; repe cmpsb byte ptr [esi], byte ptr es:[edi]
je short loc_57a7a9
db 080h,0FAh,04h ; cmp dl, 4
je short loc_57a79a
db 080h,0FAh,01Bh ; cmp dl, 0x1b
jne short loc_57a7a9
loc_57a79a:
db 06Ah,03h ; push 3
db 08Bh,0CDh ; mov ecx, ebp
db 089h,09Dh,0D8h,00h,00h,00h ; mov dword ptr [ebp + 0xd8], ebx
call near ptr _ZN12CMenuManager13SetHelperTextEi
loc_57a7a9:
db 0Fh,0BEh,095h,05Dh,01h,00h,00h ; movsx edx, byte ptr [ebp + 0x15d]
db 08Bh,074h,024h,010h ; mov esi, dword ptr [esp + 0x10]
db 069h,0D2h,0E2h,00h,00h,00h ; imul edx, edx, 0xe2
db 0Fh,0B6h,084h,032h ; movzx eax, byte ptr [edx + esi + 0x8ce012]
dd offset unk_8ce012
db 08Bh,0Dh ; mov ecx, dword ptr [0xc17044]
dd offset unk_c17044
db 083h,0C0h,0E5h ; add eax, -0x1b
db 083h,0F8h,023h ; cmp eax, 0x23
db 0Fh,087h,05Fh,0Ah,00h,00h ; ja 0x57b233
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x57b3e8]
dd offset loc_57b3e8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57b3d0]
dd offset loc_57b3d0
loc_57a7e2:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57a7fd
db 0D9h,05h ; fld dword ptr [0x858b3c]
dd offset unk_858b3c
db 0C7h,084h,024h,0BCh,00h,00h,00h,00h,00h,0C8h,042h ; mov dword ptr [esp + 0xbc], 0x42c80000
jmp short loc_57a81e
loc_57a7fd:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D9h,054h,024h,010h ; fst dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x865450]
dd offset unk_865450
db 0D9h,044h,024h,010h ; fld dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x86544c]
dd offset unk_86544c
db 0D9h,09Ch,024h,0BCh,00h,00h,00h ; fstp dword ptr [esp + 0xbc]
loc_57a81e:
db 081h,03Dh ; cmp dword ptr [0xc17048], 0x1c0
dd offset unk_c17048
db 0C0h,01h,00h,00h
jne short loc_57a847
db 0C7h,044h,024h,060h,00h,00h,0A0h,041h ; mov dword ptr [esp + 0x60], 0x41a00000
db 0C7h,084h,024h,0A4h,00h,00h,00h,00h,00h,080h,040h ; mov dword ptr [esp + 0xa4], 0x40800000
db 0C7h,044h,024h,068h,00h,00h,0FAh,042h ; mov dword ptr [esp + 0x68], 0x42fa0000
jmp short loc_57a872
loc_57a847:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D9h,05h ; fld dword ptr [0x865448]
dd offset unk_865448
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,060h ; fstp dword ptr [esp + 0x60]
db 0D9h,05h ; fld dword ptr [0x865358]
dd offset unk_865358
db 0D8h,0C9h ; fmul st(1)
db 0D9h,09Ch,024h,0A4h,00h,00h,00h ; fstp dword ptr [esp + 0xa4]
db 0D8h,0Dh ; fmul dword ptr [0x865294]
dd offset unk_865294
db 0D9h,05Ch,024h,068h ; fstp dword ptr [esp + 0x68]
loc_57a872:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57a887
db 0C7h,084h,024h,0B4h,00h,00h,00h,00h,00h,0FAh,043h ; mov dword ptr [esp + 0xb4], 0x43fa0000
jmp short loc_57a89a
loc_57a887:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865444]
dd offset unk_865444
db 0D9h,09Ch,024h,0B4h,00h,00h,00h ; fstp dword ptr [esp + 0xb4]
loc_57a89a:
call near ptr __ftol2
db 0DBh,045h,03Ch ; fild dword ptr [ebp + 0x3c]
db 08Bh,054h,024h,060h ; mov edx, dword ptr [esp + 0x60]
db 050h ; push eax
db 0D8h,0Dh ; fmul dword ptr [0x865440]
dd offset unk_865440
db 08Bh,084h,024h,0A8h,00h,00h,00h ; mov eax, dword ptr [esp + 0xa8]
db 051h ; push ecx
db 08Bh,08Ch,024h,0C4h,00h,00h,00h ; mov ecx, dword ptr [esp + 0xc4]
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 051h ; push ecx
db 08Bh,04Ch,024h,074h ; mov ecx, dword ptr [esp + 0x74]
db 052h ; push edx
db 08Bh,094h,024h,0C4h,00h,00h,00h ; mov edx, dword ptr [esp + 0xc4]
db 050h ; push eax
db 051h ; push ecx
db 052h ; push edx
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13DisplaySliderEffffffi
db 08Bh,04Dh,054h ; mov ecx, dword ptr [ebp + 0x54]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 08Bh,044h,024h,024h ; mov eax, dword ptr [esp + 0x24]
db 03Bh,0C1h ; cmp eax, ecx
jne near ptr loc_57b233
db 08Ah,044h,024h,01Bh ; mov al, byte ptr [esp + 0x1b]
db 084h,0C0h ; test al, al
je near ptr loc_57b233
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,018h ; fsubr dword ptr [esp + 0x18]
call near ptr __ftol2
db 050h ; push eax
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57a953
db 0C7h,085h,00h,01Bh,00h,00h,07h,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 7
jmp near ptr loc_57b233
loc_57a953:
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,01Ch ; fadd dword ptr [esp + 0x1c]
call near ptr __ftol2
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je near ptr loc_57b229
db 0DBh,085h,0BCh,00h,00h,00h ; fild dword ptr [ebp + 0xbc]
db 068h,00h,00h,0FAh,043h ; push 0x43fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0C7h,085h,00h,01Bh,00h,00h,06h,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 6
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
jmp near ptr loc_57aff2
loc_57a9dc:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57a9f4
db 0D9h,05h ; fld dword ptr [0x858b3c]
dd offset unk_858b3c
db 0C7h,044h,024h,070h,00h,00h,0C8h,042h ; mov dword ptr [esp + 0x70], 0x42c80000
jmp short loc_57aa12
loc_57a9f4:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D9h,054h,024h,010h ; fst dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x865450]
dd offset unk_865450
db 0D9h,044h,024h,010h ; fld dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x86544c]
dd offset unk_86544c
db 0D9h,05Ch,024h,070h ; fstp dword ptr [esp + 0x70]
loc_57aa12:
db 081h,03Dh ; cmp dword ptr [0xc17048], 0x1c0
dd offset unk_c17048
db 0C0h,01h,00h,00h
jne short loc_57aa3b
db 0C7h,084h,024h,0ACh,00h,00h,00h,00h,00h,0A0h,041h ; mov dword ptr [esp + 0xac], 0x41a00000
db 0C7h,044h,024h,078h,00h,00h,080h,040h ; mov dword ptr [esp + 0x78], 0x40800000
db 0C7h,044h,024h,038h,00h,00h,0BEh,042h ; mov dword ptr [esp + 0x38], 0x42be0000
jmp short loc_57aa66
loc_57aa3b:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D9h,05h ; fld dword ptr [0x865448]
dd offset unk_865448
db 0D8h,0C9h ; fmul st(1)
db 0D9h,09Ch,024h,0ACh,00h,00h,00h ; fstp dword ptr [esp + 0xac]
db 0D9h,05h ; fld dword ptr [0x865358]
dd offset unk_865358
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,078h ; fstp dword ptr [esp + 0x78]
db 0D8h,0Dh ; fmul dword ptr [0x86543c]
dd offset unk_86543c
db 0D9h,05Ch,024h,038h ; fstp dword ptr [esp + 0x38]
loc_57aa66:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57aa7b
db 0C7h,084h,024h,080h,00h,00h,00h,00h,00h,0FAh,043h ; mov dword ptr [esp + 0x80], 0x43fa0000
jmp short loc_57aa8e
loc_57aa7b:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865444]
dd offset unk_865444
db 0D9h,09Ch,024h,080h,00h,00h,00h ; fstp dword ptr [esp + 0x80]
loc_57aa8e:
call near ptr __ftol2
db 0Fh,0BEh,04Dh,050h ; movsx ecx, byte ptr [ebp + 0x50]
db 08Bh,054h,024h,070h ; mov edx, dword ptr [esp + 0x70]
db 089h,04Ch,024h,014h ; mov dword ptr [esp + 0x14], ecx
db 050h ; push eax
db 08Bh,084h,024h,0B0h,00h,00h,00h ; mov eax, dword ptr [esp + 0xb0]
db 0DBh,044h,024h,018h ; fild dword ptr [esp + 0x18]
db 051h ; push ecx
db 08Bh,08Ch,024h,080h,00h,00h,00h ; mov ecx, dword ptr [esp + 0x80]
db 0D8h,0Dh ; fmul dword ptr [0x85a7d4]
dd offset unk_85a7d4
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 052h ; push edx
db 08Bh,054h,024h,044h ; mov edx, dword ptr [esp + 0x44]
db 050h ; push eax
db 08Bh,084h,024h,090h,00h,00h,00h ; mov eax, dword ptr [esp + 0x90]
db 051h ; push ecx
db 052h ; push edx
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13DisplaySliderEffffffi
db 08Bh,04Ch,024h,024h ; mov ecx, dword ptr [esp + 0x24]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 03Bh,04Dh,054h ; cmp ecx, dword ptr [ebp + 0x54]
jne near ptr loc_57b233
db 08Ah,044h,024h,01Bh ; mov al, byte ptr [esp + 0x1b]
db 084h,0C0h ; test al, al
je near ptr loc_57b233
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 068h,00h,00h,0F0h,042h ; push 0x42f00000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0BEh,042h ; push 0x42be0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,018h ; fsubr dword ptr [esp + 0x18]
call near ptr __ftol2
db 050h ; push eax
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57ab4e
db 0C7h,085h,00h,01Bh,00h,00h,0Bh,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xb
jmp near ptr loc_57b233
loc_57ab4e:
db 068h,00h,00h,0F0h,042h ; push 0x42f00000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0BEh,042h ; push 0x42be0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,01Ch ; fadd dword ptr [esp + 0x1c]
call near ptr __ftol2
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je near ptr loc_57b229
db 0DBh,085h,0BCh,00h,00h,00h ; fild dword ptr [ebp + 0xbc]
db 068h,00h,00h,0FAh,043h ; push 0x43fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0C7h,085h,00h,01Bh,00h,00h,0Ah,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xa
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,041h ; test ah, 0x41
je near ptr loc_57b229
db 0DBh,085h,0C0h,00h,00h,00h ; fild dword ptr [ebp + 0xc0]
db 068h,00h,00h,0BEh,042h ; push 0x42be0000
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
db 0D8h,05Ch,024h,010h ; fcomp dword ptr [esp + 0x10]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,041h ; test ah, 0x41
je near ptr loc_57b229
db 068h,00h,00h,0F0h,042h ; push 0x42f00000
jmp near ptr loc_57b027
loc_57ac0a:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57ac25
db 0D9h,05h ; fld dword ptr [0x858b3c]
dd offset unk_858b3c
db 0C7h,084h,024h,0A0h,00h,00h,00h,00h,00h,0C8h,042h ; mov dword ptr [esp + 0xa0], 0x42c80000
jmp short loc_57ac46
loc_57ac25:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D9h,054h,024h,010h ; fst dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x865450]
dd offset unk_865450
db 0D9h,044h,024h,010h ; fld dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x86544c]
dd offset unk_86544c
db 0D9h,09Ch,024h,0A0h,00h,00h,00h ; fstp dword ptr [esp + 0xa0]
loc_57ac46:
db 081h,03Dh ; cmp dword ptr [0xc17048], 0x1c0
dd offset unk_c17048
db 0C0h,01h,00h,00h
jne short loc_57ac75
db 0C7h,084h,024h,088h,00h,00h,00h,00h,00h,0A0h,041h ; mov dword ptr [esp + 0x88], 0x41a00000
db 0C7h,084h,024h,0A8h,00h,00h,00h,00h,00h,080h,040h ; mov dword ptr [esp + 0xa8], 0x40800000
db 0C7h,084h,024h,090h,00h,00h,00h,00h,00h,0FAh,042h ; mov dword ptr [esp + 0x90], 0x42fa0000
jmp short loc_57aca6
loc_57ac75:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D9h,05h ; fld dword ptr [0x865448]
dd offset unk_865448
db 0D8h,0C9h ; fmul st(1)
db 0D9h,09Ch,024h,088h,00h,00h,00h ; fstp dword ptr [esp + 0x88]
db 0D9h,05h ; fld dword ptr [0x865358]
dd offset unk_865358
db 0D8h,0C9h ; fmul st(1)
db 0D9h,09Ch,024h,0A8h,00h,00h,00h ; fstp dword ptr [esp + 0xa8]
db 0D8h,0Dh ; fmul dword ptr [0x865294]
dd offset unk_865294
db 0D9h,09Ch,024h,090h,00h,00h,00h ; fstp dword ptr [esp + 0x90]
loc_57aca6:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57acb8
db 0C7h,044h,024h,03Ch,00h,00h,0FAh,043h ; mov dword ptr [esp + 0x3c], 0x43fa0000
jmp short loc_57acc8
loc_57acb8:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865444]
dd offset unk_865444
db 0D9h,05Ch,024h,03Ch ; fstp dword ptr [esp + 0x3c]
loc_57acc8:
call near ptr __ftol2
db 0Fh,0BEh,055h,04Fh ; movsx edx, byte ptr [ebp + 0x4f]
db 050h ; push eax
db 08Bh,084h,024h,0A4h,00h,00h,00h ; mov eax, dword ptr [esp + 0xa4]
db 089h,054h,024h,018h ; mov dword ptr [esp + 0x18], edx
db 08Bh,094h,024h,0ACh,00h,00h,00h ; mov edx, dword ptr [esp + 0xac]
db 051h ; push ecx
db 0DBh,044h,024h,01Ch ; fild dword ptr [esp + 0x1c]
db 08Bh,08Ch,024h,090h,00h,00h,00h ; mov ecx, dword ptr [esp + 0x90]
db 0D8h,0Dh ; fmul dword ptr [0x85a7d4]
dd offset unk_85a7d4
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 050h ; push eax
db 08Bh,084h,024h,09Ch,00h,00h,00h ; mov eax, dword ptr [esp + 0x9c]
db 051h ; push ecx
db 08Bh,04Ch,024h,04Ch ; mov ecx, dword ptr [esp + 0x4c]
db 052h ; push edx
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13DisplaySliderEffffffi
db 08Bh,054h,024h,024h ; mov edx, dword ptr [esp + 0x24]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 03Bh,055h,054h ; cmp edx, dword ptr [ebp + 0x54]
jne near ptr loc_57b233
db 08Ah,044h,024h,01Bh ; mov al, byte ptr [esp + 0x1b]
db 084h,0C0h ; test al, al
je near ptr loc_57b233
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,018h ; fsubr dword ptr [esp + 0x18]
call near ptr __ftol2
db 050h ; push eax
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57ad8b
db 0C7h,085h,00h,01Bh,00h,00h,0Dh,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xd
jmp near ptr loc_57b233
loc_57ad8b:
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,01Ch ; fadd dword ptr [esp + 0x1c]
call near ptr __ftol2
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je near ptr loc_57b229
db 0DBh,085h,0BCh,00h,00h,00h ; fild dword ptr [ebp + 0xbc]
db 068h,00h,00h,0FAh,043h ; push 0x43fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0C7h,085h,00h,01Bh,00h,00h,0Ch,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xc
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
jmp near ptr loc_57aff2
loc_57ae14:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57ae2c
db 0D9h,05h ; fld dword ptr [0x858b3c]
dd offset unk_858b3c
db 0C7h,044h,024h,044h,00h,00h,0C8h,042h ; mov dword ptr [esp + 0x44], 0x42c80000
jmp short loc_57ae4a
loc_57ae2c:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D9h,054h,024h,010h ; fst dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x865450]
dd offset unk_865450
db 0D9h,044h,024h,010h ; fld dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x86544c]
dd offset unk_86544c
db 0D9h,05Ch,024h,044h ; fstp dword ptr [esp + 0x44]
loc_57ae4a:
db 081h,03Dh ; cmp dword ptr [0xc17048], 0x1c0
dd offset unk_c17048
db 0C0h,01h,00h,00h
jne short loc_57ae70
db 0C7h,044h,024h,04Ch,00h,00h,0A0h,041h ; mov dword ptr [esp + 0x4c], 0x41a00000
db 0C7h,044h,024h,054h,00h,00h,080h,040h ; mov dword ptr [esp + 0x54], 0x40800000
db 0C7h,044h,024h,05Ch,00h,00h,0FAh,042h ; mov dword ptr [esp + 0x5c], 0x42fa0000
jmp short loc_57ae98
loc_57ae70:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D9h,05h ; fld dword ptr [0x865448]
dd offset unk_865448
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,04Ch ; fstp dword ptr [esp + 0x4c]
db 0D9h,05h ; fld dword ptr [0x865358]
dd offset unk_865358
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,054h ; fstp dword ptr [esp + 0x54]
db 0D8h,0Dh ; fmul dword ptr [0x865294]
dd offset unk_865294
db 0D9h,05Ch,024h,05Ch ; fstp dword ptr [esp + 0x5c]
loc_57ae98:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57aeaa
db 0C7h,044h,024h,064h,00h,00h,0FAh,043h ; mov dword ptr [esp + 0x64], 0x43fa0000
jmp short loc_57aeba
loc_57aeaa:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865444]
dd offset unk_865444
db 0D9h,05Ch,024h,064h ; fstp dword ptr [esp + 0x64]
loc_57aeba:
call near ptr __ftol2
db 0D9h,045h,040h ; fld dword ptr [ebp + 0x40]
db 0D8h,025h ; fsub dword ptr [0x86524c]
dd offset unk_86524c
db 08Bh,054h,024h,054h ; mov edx, dword ptr [esp + 0x54]
db 050h ; push eax
db 08Bh,044h,024h,048h ; mov eax, dword ptr [esp + 0x48]
db 051h ; push ecx
db 08Bh,04Ch,024h,054h ; mov ecx, dword ptr [esp + 0x54]
db 0D8h,0Dh ; fmul dword ptr [0x865438]
dd offset unk_865438
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 050h ; push eax
db 08Bh,044h,024h,068h ; mov eax, dword ptr [esp + 0x68]
db 051h ; push ecx
db 08Bh,04Ch,024h,074h ; mov ecx, dword ptr [esp + 0x74]
db 052h ; push edx
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13DisplaySliderEffffffi
db 08Bh,054h,024h,024h ; mov edx, dword ptr [esp + 0x24]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 03Bh,055h,054h ; cmp edx, dword ptr [ebp + 0x54]
jne near ptr loc_57b233
db 08Ah,044h,024h,01Bh ; mov al, byte ptr [esp + 0x1b]
db 084h,0C0h ; test al, al
je near ptr loc_57b233
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,018h ; fsubr dword ptr [esp + 0x18]
call near ptr __ftol2
db 050h ; push eax
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57af6e
db 0C7h,085h,00h,01Bh,00h,00h,09h,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 9
jmp near ptr loc_57b233
loc_57af6e:
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,01Ch ; fadd dword ptr [esp + 0x1c]
call near ptr __ftol2
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je near ptr loc_57b229
db 0DBh,085h,0BCh,00h,00h,00h ; fild dword ptr [ebp + 0xbc]
db 068h,00h,00h,0FAh,043h ; push 0x43fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0C7h,085h,00h,01Bh,00h,00h,08h,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 8
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
loc_57aff2:
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,041h ; test ah, 0x41
je near ptr loc_57b229
db 0DBh,085h,0C0h,00h,00h,00h ; fild dword ptr [ebp + 0xc0]
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
db 0D8h,05Ch,024h,010h ; fcomp dword ptr [esp + 0x10]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,041h ; test ah, 0x41
je near ptr loc_57b229
db 068h,00h,00h,016h,043h ; push 0x43160000
loc_57b027:
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
db 0D8h,05Ch,024h,010h ; fcomp dword ptr [esp + 0x10]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,05h ; test ah, 5
jp near ptr loc_57b233
jmp near ptr loc_57b229
loc_57b042:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57b05a
db 0D9h,05h ; fld dword ptr [0x858b3c]
dd offset unk_858b3c
db 0C7h,044h,024h,06Ch,00h,00h,0C8h,042h ; mov dword ptr [esp + 0x6c], 0x42c80000
jmp short loc_57b078
loc_57b05a:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D9h,054h,024h,010h ; fst dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x865450]
dd offset unk_865450
db 0D9h,044h,024h,010h ; fld dword ptr [esp + 0x10]
db 0D8h,0Dh ; fmul dword ptr [0x86544c]
dd offset unk_86544c
db 0D9h,05Ch,024h,06Ch ; fstp dword ptr [esp + 0x6c]
loc_57b078:
db 081h,03Dh ; cmp dword ptr [0xc17048], 0x1c0
dd offset unk_c17048
db 0C0h,01h,00h,00h
jne short loc_57b0a1
db 0C7h,044h,024h,074h,00h,00h,0A0h,041h ; mov dword ptr [esp + 0x74], 0x41a00000
db 0C7h,044h,024h,07Ch,00h,00h,080h,040h ; mov dword ptr [esp + 0x7c], 0x40800000
db 0C7h,084h,024h,084h,00h,00h,00h,00h,00h,0FAh,042h ; mov dword ptr [esp + 0x84], 0x42fa0000
jmp short loc_57b0cc
loc_57b0a1:
db 0DBh,05h ; fild dword ptr [0xc17048]
dd offset unk_c17048
db 0D9h,05h ; fld dword ptr [0x865448]
dd offset unk_865448
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,074h ; fstp dword ptr [esp + 0x74]
db 0D9h,05h ; fld dword ptr [0x865358]
dd offset unk_865358
db 0D8h,0C9h ; fmul st(1)
db 0D9h,05Ch,024h,07Ch ; fstp dword ptr [esp + 0x7c]
db 0D8h,0Dh ; fmul dword ptr [0x865294]
dd offset unk_865294
db 0D9h,09Ch,024h,084h,00h,00h,00h ; fstp dword ptr [esp + 0x84]
loc_57b0cc:
db 081h,0F9h,080h,02h,00h,00h ; cmp ecx, 0x280
jne short loc_57b0de
db 0C7h,044h,024h,028h,00h,00h,0FAh,043h ; mov dword ptr [esp + 0x28], 0x43fa0000
jmp short loc_57b0ee
loc_57b0de:
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 0D8h,0Dh ; fmul dword ptr [0x865444]
dd offset unk_865444
db 0D9h,05Ch,024h,028h ; fstp dword ptr [esp + 0x28]
loc_57b0ee:
call near ptr __ftol2
db 0D9h,05h ; fld dword ptr [0xb6ec1c]
dd offset _ZN7CCamera20m_fMouseAccelHorzntlE
db 0D8h,035h ; fdiv dword ptr [0x8651a8]
dd offset unk_8651a8
db 08Bh,054h,024h,07Ch ; mov edx, dword ptr [esp + 0x7c]
db 050h ; push eax
db 08Bh,044h,024h,070h ; mov eax, dword ptr [esp + 0x70]
db 051h ; push ecx
db 08Bh,04Ch,024h,07Ch ; mov ecx, dword ptr [esp + 0x7c]
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
db 050h ; push eax
db 08Bh,084h,024h,090h,00h,00h,00h ; mov eax, dword ptr [esp + 0x90]
db 051h ; push ecx
db 08Bh,04Ch,024h,038h ; mov ecx, dword ptr [esp + 0x38]
db 052h ; push edx
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager13DisplaySliderEffffffi
db 08Bh,054h,024h,024h ; mov edx, dword ptr [esp + 0x24]
db 089h,044h,024h,010h ; mov dword ptr [esp + 0x10], eax
db 03Bh,055h,054h ; cmp edx, dword ptr [ebp + 0x54]
jne near ptr loc_57b233
db 08Ah,044h,024h,01Bh ; mov al, byte ptr [esp + 0x1b]
db 084h,0C0h ; test al, al
je near ptr loc_57b233
db 0DBh,044h,024h,010h ; fild dword ptr [esp + 0x10]
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,05Ch,024h,014h ; fstp dword ptr [esp + 0x14]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,06Ch,024h,018h ; fsubr dword ptr [esp + 0x18]
call near ptr __ftol2
db 050h ; push eax
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57b1a2
db 0C7h,085h,00h,01Bh,00h,00h,0Fh,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xf
jmp near ptr loc_57b233
loc_57b1a2:
db 068h,00h,00h,016h,043h ; push 0x43160000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,0FAh,042h ; push 0x42fa0000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
db 0DBh,05h ; fild dword ptr [0xc17044]
dd offset unk_c17044
db 050h ; push eax
db 051h ; push ecx
db 08Bh,0CDh ; mov ecx, ebp
db 0D9h,01Ch,024h ; fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
db 050h ; push eax
db 068h,00h,00h,040h,040h ; push 0x40400000
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,044h,024h,01Ch ; fadd dword ptr [esp + 0x1c]
call near ptr __ftol2
db 050h ; push eax
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager10CheckHoverEiiii
db 084h,0C0h ; test al, al
je short loc_57b229
db 0DBh,085h,0BCh,00h,00h,00h ; fild dword ptr [ebp + 0xbc]
db 068h,00h,00h,0FAh,043h ; push 0x43fa0000
db 08Bh,0CDh ; mov ecx, ebp
db 0C7h,085h,00h,01Bh,00h,00h,0Eh,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0xe
db 0D9h,05Ch,024h,018h ; fstp dword ptr [esp + 0x18]
call near ptr _ZN12CMenuManager8StretchXEf
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,041h ; test ah, 0x41
jne short loc_57b233
loc_57b229:
db 0C7h,085h,00h,01Bh,00h,00h,010h,00h,00h,00h ; mov dword ptr [ebp + 0x1b00], 0x10
loc_57b233:
db 08Bh,044h,024h,01Ch ; mov eax, dword ptr [esp + 0x1c]
db 085h,0C0h ; test eax, eax
je short loc_57b26e
db 050h ; push eax
db 08Bh,044h,024h,030h ; mov eax, dword ptr [esp + 0x30]
db 050h ; push eax
db 068h,00h,00h,070h,042h ; push 0x42700000
call near ptr _ZN5CFont14GetNumberLinesEffPt
db 0Fh,0BFh,0C8h ; movsx ecx, ax
db 06Bh,0C9h,01Dh ; imul ecx, ecx, 0x1d
db 083h,0C4h,0Ch ; add esp, 0xc
db 085h,0C9h ; test ecx, ecx
db 089h,04Ch,024h,014h ; mov dword ptr [esp + 0x14], ecx
db 0DBh,044h,024h,014h ; fild dword ptr [esp + 0x14]
jge short loc_57b266
db 0D8h,05h ; fadd dword ptr [0x858c54]
dd offset unk_858c54
loc_57b266:
db 0D8h,044h,024h,02Ch ; fadd dword ptr [esp + 0x2c]
db 0D9h,05Ch,024h,02Ch ; fstp dword ptr [esp + 0x2c]
loc_57b26e:
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 069h,0C0h,0E2h,00h,00h,00h ; imul eax, eax, 0xe2
db 080h,0BCh,06h ; cmp byte ptr [esi + eax + 0x8ce012], 0x20
dd offset unk_8ce012
db 020h
jne short loc_57b293
db 0D9h,044h,024h,02Ch ; fld dword ptr [esp + 0x2c]
db 0D8h,05h ; fadd dword ptr [0x858ce0]
dd offset fVehicleLODDistance
db 0D9h,05Ch,024h,02Ch ; fstp dword ptr [esp + 0x2c]
loc_57b293:
db 08Bh,04Ch,024h,024h ; mov ecx, dword ptr [esp + 0x24]
db 041h ; inc ecx
db 083h,0F9h,0Ch ; cmp ecx, 0xc
db 089h,04Ch,024h,024h ; mov dword ptr [esp + 0x24], ecx
db 0Fh,08Ch,04Bh,0E6h,0FFh,0FFh ; jl 0x5798f0
db 0Fh,0BEh,085h,05Dh,01h,00h,00h ; movsx eax, byte ptr [ebp + 0x15d]
db 083h,0F8h,028h ; cmp eax, 0x28
db 077h,017h ; ja 0x57b2c8
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x57b414]
dd offset loc_57b414
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x57b40c]
dd offset loc_57b40c
loc_57b2bf:
db 06Ah,00h ; push 0
db 08Bh,0CDh ; mov ecx, ebp
call near ptr _ZN12CMenuManager17DisplayHelperTextEPc
loc_57b2c8:
db 05Fh ; pop edi
db 05Eh ; pop esi
db 05Dh ; pop ebp
db 05Bh ; pop ebx
db 081h,0C4h,020h,01h,00h,00h ; add esp, 0x120
db 0C2h,04h,00h ; ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57b2d8:
dd offset loc_5797a1
dd offset loc_5797fd
dd offset loc_579813
dd offset loc_5797cd
dd offset loc_5797b7
dd offset loc_579813
loc_57b2f0:
db 00h,05h,05h,05h,05h,01h,02h,05h,05h,05h,05h,03h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,04h,08Bh,0FFh
loc_57b310:
dd offset loc_579ef0
dd offset loc_579dde
dd offset loc_579de6
dd offset loc_579db9
dd offset loc_579db1
dd offset loc_579dc1
dd offset loc_579dd6
dd offset loc_579e37
dd offset loc_579e67
dd offset loc_579dee
dd offset loc_579eae
dd offset loc_579ef8
dd offset loc_57a0d3
dd offset loc_579f57
dd offset loc_579f6f
dd offset loc_579f77
dd offset loc_579f7f
dd offset loc_579f87
dd offset loc_579f8f
dd offset loc_579f97
dd offset loc_57a05a
dd offset loc_57a141
dd offset loc_579fb0
dd offset loc_57a005
dd offset loc_579e7a
dd offset loc_579f4f
dd offset loc_579e6f
dd offset loc_57a168
loc_57b380:
db 00h,01h,02h,01Bh,01Bh,01Bh,03h,04h,05h,06h,07h,08h,09h,01Bh,01Bh,01Bh
db 01Bh,01Bh,0Ah,0Bh,0Ch,01Bh,0Dh,0Eh,0Fh,010h,011h,012h,013h,01Bh,01Bh,01Bh
db 014h,01Bh,015h,016h,017h,01Bh,01Bh,018h,019h,01Ah,08Bh,0FFh
loc_57b3ac:
dd offset loc_579e05
dd offset loc_579e0f
dd offset loc_579e19
dd offset loc_579e23
dd offset loc_579e2d
loc_57b3c0:
dd offset loc_579ec8
dd offset loc_579ed2
dd offset loc_579edc
dd offset loc_579ee6
loc_57b3d0:
dd offset loc_57a7e2
dd offset loc_57a9dc
dd offset loc_57ac0a
dd offset loc_57ae14
dd offset loc_57b042
dd offset loc_57b233
loc_57b3e8:
db 00h,01h,02h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,03h,04h
loc_57b40c:
dd offset loc_57b2bf
dd offset loc_57b2c8
loc_57b414:
db 00h,01h,01h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,01h,01h,01h,01h
db 01h,01h,01h,01h,00h,01h,01h,00h,00h,090h,090h,090h
.text ends
end
