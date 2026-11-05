.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern aFec_tsk:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c94:byte
extern unk_858cb0:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85989c:byte
extern unk_859a44:byte
extern unk_866b70:byte
extern unk_bab210:byte
extern unk_c17044:byte
extern unk_c17048:byte
public drawTripSkipText
.text segment byte public use32 'CODE'
drawTripSkipText:
sub esp, 01Ch
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
push 0FFh
fmul dword ptr ds:[unk_859520]
push 0FFh
fld dword ptr ds:[unk_858c94]
lea ecx, [esp + 018h]
fmul st(0), st(1)
fst dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fst dword ptr [esp + 010h]
fmul dword ptr ds:[unk_866b70]
fsubp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_85989c]
fsubp st(1), st(0)
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr ds:[unk_859a44]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a44]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 010h]
push eax
mov ecx, offset unk_bab210
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 8
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 2
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 8
push 4
lea edx, [esp + 0Ch]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 4
push offset aFec_tsk
fst dword ptr [esp + 8]
mov ecx, offset TheText
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN5CText3GetEPKc
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
push eax
fmul dword ptr ds:[unk_866b70]
sub esp, 8
fsubr dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85989c]
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859a44]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a44]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c94]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 028h
ret
db 090h,090h,090h
.text ends
end
