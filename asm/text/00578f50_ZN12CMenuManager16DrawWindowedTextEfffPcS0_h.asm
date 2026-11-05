.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN5CFont11GetTextRectEP5CRectffPt:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_858b48:byte
extern unk_858b90:byte
extern unk_858f14:byte
extern unk_858f8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859994:byte
extern unk_8599d0:byte
extern unk_865430:byte
extern unk_865434:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager16DrawWindowedTextEfffPcS0_h
public loc_579015
public loc_579025
public loc_57903b
public loc_57904b
public loc_5790a6
public loc_5790b2
public loc_5791cc
public loc_579260
public loc_579270
public loc_579286
public loc_579296
public loc_579319
.text segment byte public use32 'CODE'
_ZN12CMenuManager16DrawWindowedTextEfffPcS0_h:
sub esp, 01Ch
fld dword ptr [esp + 020h]
push ebp
fadd dword ptr [esp + 02Ch]
push esi
push edi
push ecx
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], 049742400h
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 028h], 049742400h
mov dword ptr [esp + 024h], 0C9742400h
mov dword ptr [esp + 020h], 0C9742400h
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp]
call near ptr _ZN5CFont19SetRightJustifyWrapEf
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 038h]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov ebp, dword ptr [esp + 048h]
push ebp
call near ptr _ZN5CFont14SetOrientationEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 0Ch
cmp eax, 01C0h
jne short loc_579015
mov dword ptr [esp + 040h], 03F800000h
jmp short loc_579025
loc_579015:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 040h]
loc_579025:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_57903b
mov dword ptr [esp + 0Ch], 03F333333h
jmp short loc_57904b
loc_57903b:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865434]
fstp dword ptr [esp + 0Ch]
loc_57904b:
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
call near ptr _ZN5CFont8SetScaleEf
mov esi, dword ptr [esp + 044h]
add esp, 8
push esi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov edx, dword ptr [esp + 030h]
mov edi, dword ptr [esp + 02Ch]
push eax
push edx
lea eax, [esp + 020h]
push edi
push eax
call near ptr _ZN5CFont11GetTextRectEP5CRectffPt
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858b90]
mov eax, dword ptr ds:[unk_c17048]
add esp, 010h
cmp eax, 01C0h
fstp dword ptr [esp + 018h]
jne short loc_5790a6
fld dword ptr ds:[unk_858f8c]
jmp short loc_5790b2
loc_5790a6:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865430]
loc_5790b2:
fadd dword ptr [esp + 024h]
push 0BEh
push 0
push 0
push 0
fstp dword ptr [esp + 034h]
lea ecx, [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 2
call near ptr _ZN5CFont7SetEdgeEa
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17048]
add esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr _ZN5CFont8SetWrapxEf
mov eax, dword ptr [esp + 044h]
add esp, 0Ch
test eax, eax
je short loc_5791cc
cmp byte ptr [eax], 0
je short loc_5791cc
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_8599d0]
fsubr dword ptr [esp + 028h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_5791cc:
test esi, esi
je near ptr loc_579319
cmp byte ptr [esi], 0
je near ptr loc_579319
fild dword ptr ds:[unk_c17044]
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp]
call near ptr _ZN5CFont19SetRightJustifyWrapEf
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esp + 038h]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
push ebp
call near ptr _ZN5CFont14SetOrientationEh
mov eax, dword ptr ds:[unk_c17048]
add esp, 0Ch
cmp eax, 01C0h
jne short loc_579260
mov dword ptr [esp + 034h], 03F800000h
jmp short loc_579270
loc_579260:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 034h]
loc_579270:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_579286
mov dword ptr [esp + 02Ch], 03F333333h
jmp short loc_579296
loc_579286:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865434]
fstp dword ptr [esp + 02Ch]
loc_579296:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
push edx
push eax
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
push 3
lea ecx, [esp + 038h]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 2
call near ptr _ZN5CFont21SetDropShadowPositionEa
add esp, 8
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 044h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push esi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
push ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858b48]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp]
push edi
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_579319:
pop edi
pop esi
pop ebp
add esp, 01Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
