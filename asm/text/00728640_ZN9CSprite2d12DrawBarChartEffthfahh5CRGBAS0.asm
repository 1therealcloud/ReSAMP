.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern __ftol2:near
extern aD_0:byte
extern fOne:byte
extern fZero:byte
extern sprintf:near
extern unk_858b10:byte
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858ca0:byte
extern unk_858cec:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
public loc_728678
public loc_7286b8
public loc_728716
public loc_7287c2
public loc_7287dd
public loc_728807
public loc_728846
public loc_728982
public loc_728a51
public loc_728a5b
public loc_728a87
.text segment byte public use32 'CODE'
_ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 028h
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 7
call dword ptr [ecx + 020h]
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
add esp, 010h
fnstsw ax
test ah, 5
jp short loc_728678
mov dword ptr [esp + 03Ch], 0
loc_728678:
movzx edx, word ptr [esp + 034h]
mov dword ptr [esp + 034h], edx
fild dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd st(0), st(1)
fst dword ptr [esp + 034h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c58]
fmulp st(1), st(0)
fadd dword ptr [esp + 02Ch]
fcom dword ptr [esp + 4]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fnstsw ax
test ah, 5
jnp short loc_7286b8
fstp st(0)
fld dword ptr [esp + 4]
loc_7286b8:
movzx edx, byte ptr [esp + 038h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 038h]
lea eax, [esp + 04Ch]
mov dword ptr [esp + 024h], ecx
push eax
fst dword ptr [esp + 8]
lea ecx, [esp + 01Ch]
fadd dword ptr [esp + 034h]
push ecx
fst dword ptr [esp + 040h]
fstp dword ptr [esp + 024h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fld dword ptr [esp + 03Ch]
add esp, 8
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fst dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_728716
fstp st(0)
fld dword ptr [esp + 8]
loc_728716:
mov edx, dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 024h], edx
movzx edx, byte ptr [esp + 04Eh]
mov dword ptr [esp + 8], edx
push ebx
push esi
fild dword ptr [esp + 010h]
mov esi, dword ptr [esp + 057h]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 024h], ecx
fmul dword ptr ds:[unk_858b8c]
push esi
call near ptr __ftol2
mov ebx, dword ptr [esp + 058h]
push eax
movzx eax, bh
mov dword ptr [esp + 05Ch], eax
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
movzx ecx, bl
mov dword ptr [esp + 05Ch], ecx
fild dword ptr [esp + 05Ch]
push eax
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
lea ecx, [esp + 060h]
push eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 024h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov cl, byte ptr [esp + 050h]
add esp, 8
test cl, cl
je near ptr loc_728846
fld dword ptr [esp + 03Ch]
fld dword ptr [esp + 8]
fst dword ptr [esp + 048h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_7287c2
fstp st(0)
fld dword ptr [esp + 048h]
loc_7287c2:
fld dword ptr [esp + 03Ch]
fld dword ptr [esp + 8]
fst dword ptr [esp + 048h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_7287dd
fstp st(0)
fld dword ptr [esp + 048h]
loc_7287dd:
fld dword ptr [esp + 034h]
movsx eax, cl
fsub dword ptr ds:[fOne]
mov dword ptr [esp + 054h], eax
fstp dword ptr [esp + 048h]
fisub dword ptr [esp + 054h]
fcom dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
je short loc_728807
fstp st(0)
fld dword ptr [esp + 048h]
loc_728807:
mov ecx, dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 05Ah]
mov edx, dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
push esi
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 05Dh]
push eax
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 060h]
push ecx
push edx
lea ecx, [esp + 058h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 024h]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_728846:
mov al, byte ptr [esp + 050h]
test al, al
je near ptr loc_728982
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_859524]
push esi
push 0
push 0
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [esp + 02Ch], ecx
push 0
fadd dword ptr [esp + 048h]
lea ecx, [esp + 058h]
mov dword ptr [esp + 03Ch], edx
fstp dword ptr [esp + 034h]
mov dword ptr [esp + 038h], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_859524]
mov eax, dword ptr [esp + 048h]
add esp, 8
push esi
db 0DCh,0C0h ; fadd st(0), st(0)
push 0
push 0
fsubr dword ptr [esp + 04Ch]
mov dword ptr [esp + 034h], ecx
push 0
fstp dword ptr [esp + 034h]
lea ecx, [esp + 058h]
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 03Ch], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 024h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_859520]
mov edx, dword ptr [esp + 048h]
add esp, 8
push esi
db 0DCh,0C0h ; fadd st(0), st(0)
push 0
push 0
fadd dword ptr [esp + 040h]
mov dword ptr [esp + 038h], ecx
push 0
fstp dword ptr [esp + 038h]
lea ecx, [esp + 058h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], edx
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 024h]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
fmul dword ptr ds:[unk_859520]
add esp, 8
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [esp + 040h]
db 0DCh,0C0h ; fadd st(0), st(0)
push esi
push 0
fsubr dword ptr [esp + 044h]
push 0
push 0
fstp dword ptr [esp + 038h]
lea ecx, [esp + 050h]
mov dword ptr [esp + 034h], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_728982:
mov al, byte ptr [esp + 04Ch]
test al, al
je near ptr loc_728a87
fld dword ptr [esp + 044h]
call near ptr __ftol2
push eax
lea edx, [esp + 018h]
push offset aD_0
push edx
call near ptr sprintf
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
mov edx, dword ptr [esp + 048h]
push edx
call near ptr _ZN5CFont8SetWrapxEf
mov eax, dword ptr [esp + 054h]
push eax
call near ptr _ZN5CFont19SetRightJustifyWrapEf
add esp, 01Ch
push esi
push 0
push 0
push 0
lea ecx, [esp + 050h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 0
call near ptr _ZN5CFont7SetEdgeEa
push 1
call near ptr _ZN5CFont12SetFontStyleEh
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cec]
add esp, 4
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b10]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
fld dword ptr [esp + 010h]
add esp, 8
call near ptr __ftol2
mov esi, eax
movzx edx, si
mov dword ptr [esp + 040h], edx
fild dword ptr [esp + 040h]
fld dword ptr [esp + 034h]
fadd dword ptr ds:[unk_858b40]
fcompp
fnstsw ax
test ah, 041h
jne short loc_728a51
push 1
call near ptr _ZN5CFont14SetOrientationEh
add esp, 4
add esi, 5
jmp short loc_728a5b
loc_728a51:
push 2
call near ptr _ZN5CFont14SetOrientationEh
add esp, 4
loc_728a5b:
fld dword ptr [esp + 038h]
lea eax, [esp + 020h]
fadd dword ptr ds:[unk_858ca0]
push eax
movzx ecx, si
sub esp, 8
mov dword ptr [esp + 04Ch], ecx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 04Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_728a87:
pop esi
pop ebx
add esp, 028h
ret
db 090h,090h,090h
.text ends
end
