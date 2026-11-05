.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern __ftol2:near
extern unk_858620:byte
extern unk_858ca0:byte
extern unk_864e10:byte
extern unk_865394:byte
extern unk_865398:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager13DisplaySliderEffffffi
public loc_576880
public loc_576912
public loc_57693c
public loc_576951
public loc_576955
public loc_57696e
public loc_576976
public loc_57698c
public loc_576998
public loc_5769ac
public loc_5769b8
public loc_5769c8
public loc_5769d4
public loc_5769e3
public loc_5769ef
public loc_576a60
public loc_576a64
public loc_576a79
public loc_576a7d
.text segment byte public use32 'CODE'
_ZN12CMenuManager13DisplaySliderEffffffi:
sub esp, 040h
fild dword ptr [esp + 05Ch]
push esi
push edi
xor esi, esi
mov edi, 010h
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 014h], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_576880:
fild dword ptr [esp + 0Ch]
push 0FFh
fld dword ptr [esp + 060h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858620]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 018h]
fmul dword ptr [esp + 058h]
fld st(1)
fmul dword ptr [esp + 05Ch]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858620]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_858620]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e10]
fcomp dword ptr [esp + 064h]
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_576912
push 0F1h
push 0CBh
push 0ACh
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
fld dword ptr [esp + 8]
mov cl, byte ptr [eax]
mov byte ptr [esp + 064h], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esp + 065h], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esp + 066h], cl
mov dl, byte ptr [eax + 3]
mov byte ptr [esp + 067h], dl
call near ptr __ftol2
mov esi, eax
jmp short loc_57693c
loc_576912:
push 06Bh
push 05Ah
push 04Ah
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov cl, byte ptr [eax]
mov byte ptr [esp + 064h], cl
mov dl, byte ptr [eax + 1]
mov byte ptr [esp + 065h], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [esp + 066h], cl
mov dl, byte ptr [eax + 3]
mov byte ptr [esp + 067h], dl
loc_57693c:
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 058h]
fnstsw ax
test ah, 041h
jne short loc_576951
fld dword ptr [esp + 054h]
jmp short loc_576955
loc_576951:
fld dword ptr [esp + 058h]
loc_576955:
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 058h]
fnstsw ax
test ah, 041h
jne short loc_57696e
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 010h], eax
jmp short loc_576976
loc_57696e:
mov ecx, dword ptr [esp + 058h]
mov dword ptr [esp + 010h], ecx
loc_576976:
mov ecx, dword ptr ds:[unk_c17048]
cmp ecx, 01C0h
jne short loc_57698c
fld dword ptr ds:[unk_858ca0]
jmp short loc_576998
loc_57698c:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865398]
loc_576998:
mov eax, dword ptr ds:[unk_c17044]
cmp eax, 0280h
jne short loc_5769ac
fld dword ptr ds:[unk_858ca0]
jmp short loc_5769b8
loc_5769ac:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865394]
loc_5769b8:
cmp ecx, 01C0h
jne short loc_5769c8
fld dword ptr ds:[unk_858ca0]
jmp short loc_5769d4
loc_5769c8:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865398]
loc_5769d4:
cmp eax, 0280h
jne short loc_5769e3
fld dword ptr ds:[unk_858ca0]
jmp short loc_5769ef
loc_5769e3:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865394]
loc_5769ef:
fadd dword ptr [esp + 8]
push 0C8h
push 0
push 0
fstp dword ptr [esp + 034h]
push 0
fld dword ptr [esp + 020h]
lea ecx, [esp + 034h]
fadd dword ptr [esp + 060h]
fsub dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr [esp + 044h]
fstp st(0)
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 040h]
fstp st(0)
fxch st(1)
fadd st(0), st(1)
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 03Ch]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fld dword ptr [esp + 05Ch]
fcomp dword ptr [esp + 060h]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_576a60
fld dword ptr [esp + 054h]
jmp short loc_576a64
loc_576a60:
fld dword ptr [esp + 058h]
loc_576a64:
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 058h]
fnstsw ax
test ah, 041h
jne short loc_576a79
fld dword ptr [esp + 054h]
jmp short loc_576a7d
loc_576a79:
fld dword ptr [esp + 058h]
loc_576a7d:
fadd dword ptr [esp + 050h]
mov eax, dword ptr [esp + 8]
lea ecx, [esp + 064h]
push ecx
fsub dword ptr [esp + 018h]
lea edx, [esp + 03Ch]
push edx
mov dword ptr [esp + 040h], eax
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 048h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 044h]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov edx, dword ptr [esp + 014h]
add esp, 8
inc edx
dec edi
test edi, edi
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 014h], edi
jg near ptr loc_576880
pop edi
mov eax, esi
pop esi
add esp, 040h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
