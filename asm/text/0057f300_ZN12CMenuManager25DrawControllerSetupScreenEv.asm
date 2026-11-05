.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN12CMenuManager19DrawControllerBoundEtb:near
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14GetStringWidthEPthh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern aFec_acc:byte
extern aFec_ans:byte
extern aFec_bac:byte
extern aFec_bra:byte
extern aFec_cen:byte
extern aFec_cmr:byte
extern aFec_con:byte
extern aFec_coy:byte
extern aFec_cro:byte
extern aFec_eex:byte
extern aFec_fia:byte
extern aFec_fir:byte
extern aFec_for:byte
extern aFec_gpb:byte
extern aFec_gpf:byte
extern aFec_hnd:byte
extern aFec_hrn:byte
extern aFec_jmp:byte
extern aFec_lba:byte
extern aFec_ldu:byte
extern aFec_lef:byte
extern aFec_lol:byte
extern aFec_lor:byte
extern aFec_lud:byte
extern aFec_nwe:byte
extern aFec_pdw:byte
extern aFec_pld:byte
extern aFec_plu:byte
extern aFec_pwe:byte
extern aFec_rig:byte
extern aFec_rsc:byte
extern aFec_rsp:byte
extern aFec_rts:byte
extern aFec_spn:byte
extern aFec_sub:byte
extern aFec_tar:byte
extern aFec_tfd:byte
extern aFec_tfl:byte
extern aFec_tfr:byte
extern aFec_tfu:byte
extern aFec_tsk:byte
extern aFec_vml:byte
extern aFec_zin:byte
extern aFec_zot:byte
extern aFeds_tb:byte
extern aFet_ccn:byte
extern aFet_ccr:byte
extern aFet_cft:byte
extern aFet_scn:byte
extern unk_865598:byte
extern unk_865608:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager25DrawControllerSetupScreenEv
public loc_57f388
public loc_57f3aa
public loc_57f708
public loc_57f70d
public loc_57f79b
public loc_57f7e9
public loc_57f89d
public loc_57f8b1
public loc_57f8c2
public loc_57f9a9
public loc_57f9af
public loc_57f9d7
public loc_57f9e1
public loc_57fa07
public loc_57fa13
public loc_57fa93
public loc_57faad
public loc_57fad9
public loc_57faf3
public loc_57fc16
public loc_57fcb8
public loc_57fcc2
.text segment byte public use32 'CODE'
_ZN12CMenuManager25DrawControllerSetupScreenEv:
sub esp, 0D8h
push esi
mov esi, ecx
push offset aFec_fir
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push offset aFec_fia
mov ecx, offset TheText
mov dword ptr [esp + 030h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_nwe
mov ecx, offset TheText
mov dword ptr [esp + 034h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_pwe
mov ecx, offset TheText
mov dword ptr [esp + 038h], eax
call near ptr _ZN5CText3GetEPKc
mov dword ptr [esp + 038h], eax
mov al, byte ptr [esi + 0B7h]
test al, al
mov ecx, offset TheText
jne short loc_57f388
push offset aFec_for
call near ptr _ZN5CText3GetEPKc
push offset aFec_bac
mov ecx, offset TheText
mov dword ptr [esp + 040h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_coy
jmp short loc_57f3aa
loc_57f388:
push offset aFec_acc
call near ptr _ZN5CText3GetEPKc
push offset aFec_bra
mov ecx, offset TheText
mov dword ptr [esp + 040h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_tsk
loc_57f3aa:
mov ecx, offset TheText
mov dword ptr [esp + 044h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_lef
mov ecx, offset TheText
mov dword ptr [esp + 058h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_rig
mov ecx, offset TheText
mov dword ptr [esp + 048h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_plu
mov ecx, offset TheText
mov dword ptr [esp + 04Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_pld
mov ecx, offset TheText
mov dword ptr [esp + 050h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_con
mov ecx, offset TheText
mov dword ptr [esp + 054h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_gpf
mov ecx, offset TheText
mov dword ptr [esp + 05Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_gpb
mov ecx, offset TheText
mov dword ptr [esp + 060h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_zin
mov ecx, offset TheText
mov dword ptr [esp + 064h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_zot
mov ecx, offset TheText
mov dword ptr [esp + 068h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_eex
mov ecx, offset TheText
mov dword ptr [esp + 06Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_rsc
mov ecx, offset TheText
mov dword ptr [esp + 070h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_rsp
mov ecx, offset TheText
mov dword ptr [esp + 074h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_rts
mov ecx, offset TheText
mov dword ptr [esp + 078h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_hrn
mov ecx, offset TheText
mov dword ptr [esp + 07Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_sub
mov ecx, offset TheText
mov dword ptr [esp + 080h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_cmr
mov ecx, offset TheText
mov dword ptr [esp + 084h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_jmp
mov ecx, offset TheText
mov dword ptr [esp + 088h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_spn
mov ecx, offset TheText
mov dword ptr [esp + 08Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_hnd
mov ecx, offset TheText
mov dword ptr [esp + 090h], eax
call near ptr _ZN5CText3GetEPKc
mov dword ptr [esp + 090h], eax
push offset aFec_tar
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push offset aFec_cro
mov ecx, offset TheText
mov dword ptr [esp + 098h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_ans
mov ecx, offset TheText
mov dword ptr [esp + 09Ch], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_pdw
mov ecx, offset TheText
mov dword ptr [esp + 0A0h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_tfl
mov ecx, offset TheText
mov dword ptr [esp + 0A4h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_tfr
mov ecx, offset TheText
mov dword ptr [esp + 0A8h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_tfu
mov ecx, offset TheText
mov dword ptr [esp + 0ACh], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_tfd
mov ecx, offset TheText
mov dword ptr [esp + 0B0h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_lba
mov ecx, offset TheText
mov dword ptr [esp + 0B4h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_vml
mov ecx, offset TheText
mov dword ptr [esp + 0B8h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_lol
mov ecx, offset TheText
mov dword ptr [esp + 0BCh], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_lor
mov ecx, offset TheText
mov dword ptr [esp + 0C0h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_lud
mov ecx, offset TheText
mov dword ptr [esp + 0C4h], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_ldu
mov ecx, offset TheText
mov dword ptr [esp + 0CCh], eax
call near ptr _ZN5CText3GetEPKc
push offset aFec_cen
mov ecx, offset TheText
mov dword ptr [esp + 0C8h], eax
call near ptr _ZN5CText3GetEPKc
push 0
mov dword ptr [esp + 0D8h], eax
mov dword ptr [esp + 0DCh], 0
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 4
push 03FD9999Ah
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 03F666666h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 3
lea eax, [esp + 8]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 2
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
mov al, byte ptr [esi + 0D0h]
add esp, 8
test al, al
fstp dword ptr [esp + 8]
mov ecx, offset TheText
jne short loc_57f708
push offset aFet_scn
jmp short loc_57f70d
loc_57f708:
push offset aFet_ccn
loc_57f70d:
call near ptr _ZN5CText3GetEPKc
push eax
mov ecx, esi
push 041300000h
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 042400000h
call near ptr _ZN12CMenuManager8StretchXEf
fsubr dword ptr [esp + 010h]
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 1
call near ptr _ZN5CFont14SetOrientationEh
movzx eax, byte ptr [esi + 0B7h]
add esp, 4
sub eax, 0
je short loc_57f79b
dec eax
jne near ptr loc_57f7e9
push offset aFet_ccr
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push 041300000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 042400000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
mov byte ptr [esp + 0Eh], 0Dh
jmp short loc_57f7e9
loc_57f79b:
push offset aFet_cft
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push 041300000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 042400000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
mov al, byte ptr [esi + 0D0h]
add esp, 0Ch
test al, al
sete al
lea eax, [eax*4 + 0Bh]
mov byte ptr [esp + 0Eh], al
loc_57f7e9:
fild dword ptr ds:[unk_c17048]
push 042480000h
mov ecx, esi
fstp dword ptr [esp + 0Ch]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 8]
push 041A00000h
mov ecx, esi
fstp dword ptr [esp + 8]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN12CMenuManager8StretchXEf
fsubr dword ptr [esp + 8]
push 042480000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchYEf
push 041A00000h
fstp dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 010h]
push 064h
push 094h
push 065h
mov dword ptr [esp + 02Ch], ecx
push 031h
lea ecx, [esp + 024h]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 034h], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 020h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
movzx eax, byte ptr [esi + 0B7h]
add esp, 8
sub eax, 0
mov byte ptr [esp + 0Fh], 0
je short loc_57f89d
dec eax
jne short loc_57f8b1
mov dword ptr [esp + 8], 019h
jmp short loc_57f8b1
loc_57f89d:
mov al, byte ptr [esi + 0D0h]
neg al
sbb eax, eax
and eax, 6
add eax, 016h
mov dword ptr [esp + 8], eax
loc_57f8b1:
mov eax, dword ptr [esp + 8]
test eax, eax
jle near ptr loc_57faf3
push ebx
push ebp
push edi
xor ebx, ebx
loc_57f8c2:
mov al, byte ptr [esi + 01B09h]
test al, al
jne near ptr loc_57f9e1
fild dword ptr [esi + 0BCh]
push 041A00000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_57f9e1
fild dword ptr [esi + 0BCh]
push 044160000h
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_57f9e1
movzx ebp, byte ptr [esp + 01Ah]
fild dword ptr [esi + 0C0h]
movzx edi, byte ptr [esp + 01Bh]
fstp dword ptr [esp + 01Ch]
mov ecx, ebp
imul ecx, edi
add ecx, 045h
mov dword ptr [esp + 010h], ecx
push ecx
fild dword ptr [esp + 014h]
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_57f9e1
fild dword ptr [esi + 0C0h]
inc edi
imul edi, ebp
fstp dword ptr [esp + 01Ch]
add edi, 045h
mov dword ptr [esp + 010h], edi
push ecx
fild dword ptr [esp + 014h]
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_57f9e1
mov edx, dword ptr [esi + 01AF8h]
cmp edx, dword ptr [esi + 0BCh]
mov dword ptr [esi + 01B04h], ebx
jne short loc_57f9a9
mov eax, dword ptr [esi + 01AFCh]
cmp eax, dword ptr [esi + 0C0h]
je short loc_57f9af
loc_57f9a9:
mov dword ptr [esi + 090h], ebx
loc_57f9af:
cmp dword ptr [esi + 01B00h], 5
jne short loc_57f9d7
cmp ebx, dword ptr [esi + 090h]
jne short loc_57f9e1
lea ecx, [esi + 038h]
mov byte ptr [esi + 01B09h], 1
mov byte ptr [esi + 01B08h], 1
mov dword ptr [esi + 0F0h], ecx
loc_57f9d7:
mov dword ptr [esi + 01B00h], 010h
loc_57f9e1:
movzx edi, byte ptr [esp + 01Bh]
cmp edi, dword ptr [esi + 090h]
push 0FFh
push 06Bh
push 05Ah
push 04Ah
je short loc_57fa07
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
jmp short loc_57fa13
loc_57fa07:
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
loc_57fa13:
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 03F19999Ah
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 03ECCCCCDh
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 0Ch
push 042C80000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fiadd dword ptr ds:[unk_c17044]
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
movzx eax, byte ptr [esi + 0B7h]
add esp, 4
sub eax, 0
je short loc_57fa93
dec eax
jne short loc_57fad9
movzx eax, byte ptr [esp + 01Ah]
mov ecx, dword ptr [ebx*4 + unk_865608]
imul eax, edi
add eax, 045h
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jmp short loc_57faad
loc_57fa93:
movzx eax, byte ptr [esp + 01Ah]
mov ecx, dword ptr [ebx*4 + unk_865598]
imul eax, edi
add eax, 045h
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
loc_57faad:
mov edx, dword ptr [esp + ecx*4 + 038h]
push edx
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 042200000h
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_57fad9:
mov al, byte ptr [esp + 01Bh]
inc al
movzx ebx, al
mov byte ptr [esp + 01Bh], al
cmp ebx, dword ptr [esp + 014h]
jl near ptr loc_57f8c2
pop edi
pop ebp
pop ebx
loc_57faf3:
push 0
push 045h
mov ecx, esi
call near ptr _ZN12CMenuManager19DrawControllerBoundEtb
mov al, byte ptr [esi + 01B09h]
test al, al
jne near ptr loc_57fcc2
push 03F800000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 03F333333h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
fild dword ptr [esi + 0BCh]
add esp, 8
push 0
push 1
push offset aFeds_tb
fstp dword ptr [esp + 01Ch]
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN5CFont14GetStringWidthEPthh
fstp dword ptr [esp + 8]
add esp, 8
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fstp dword ptr [esp + 4]
push 0420C0000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
fadd dword ptr [esp + 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_57fc16
fild dword ptr [esi + 0BCh]
push 041700000h
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_57fc16
fild dword ptr ds:[unk_c17048]
push 042040000h
mov ecx, esi
fstp dword ptr [esp + 0Ch]
fild dword ptr [esi + 0C0h]
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_57fc16
fild dword ptr ds:[unk_c17048]
push 041200000h
mov ecx, esi
fstp dword ptr [esp + 0Ch]
fild dword ptr [esi + 0C0h]
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_57fc16
mov dword ptr [esi + 01B00h], 3
jmp near ptr loc_57fcc2
loc_57fc16:
fild dword ptr [esi + 0BCh]
push 041A00000h
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp near ptr loc_57fcb8
fild dword ptr [esi + 0BCh]
push 044160000h
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchXEf
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_57fcb8
fild dword ptr [esi + 0C0h]
push 042400000h
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchYEf
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_57fcb8
fild dword ptr ds:[unk_c17048]
push 042040000h
mov ecx, esi
fstp dword ptr [esp + 0Ch]
fild dword ptr [esi + 0C0h]
fstp dword ptr [esp + 8]
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_57fcb8
mov dword ptr [esi + 01B00h], 4
jmp short loc_57fcc2
loc_57fcb8:
mov dword ptr [esi + 01B00h], 010h
loc_57fcc2:
push 2
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 4
push 03F800000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 03F333333h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
push 0FFh
push 06Bh
push 05Ah
push 04Ah
lea ecx, [esp + 028h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 4
push offset aFeds_tb
mov ecx, offset TheText
fstp dword ptr [esp + 0Ch]
call near ptr _ZN5CText3GetEPKc
push eax
push 042180000h
mov ecx, esi
call near ptr _ZN12CMenuManager8StretchYEf
fsubr dword ptr [esp + 0Ch]
push ecx
mov ecx, esi
fstp dword ptr [esp]
push 042040000h
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop esi
add esp, 0D8h
ret
db 090h
.text ends
end
