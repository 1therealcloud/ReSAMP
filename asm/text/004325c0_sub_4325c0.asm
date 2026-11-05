.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_42d680:near
extern sub_42d7e0:near
extern sub_42d950:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_858ccc:byte
extern unk_858fa0:byte
extern unk_858fe4:byte
extern unk_859018:byte
public sub_4325c0
public loc_432602
public loc_432611
public loc_43262d
public loc_43263f
public loc_432651
public loc_432654
public loc_4326a5
public loc_4326ab
public loc_4326f3
public loc_4326f7
public loc_432744
public loc_432748
public loc_432790
public loc_432794
public loc_4327b6
public loc_4327c4
public loc_4327e0
public loc_432802
public loc_432820
public loc_43283a
public loc_432840
public loc_4328aa
public loc_43290c
public loc_432922
public loc_432940
public loc_432953
public loc_432960
public loc_432973
public loc_432990
public loc_4329a7
public loc_4329c0
public loc_4329d7
public loc_4329f2
public loc_432a0b
public loc_432a20
public loc_432a39
public loc_432a4e
public loc_432a60
public loc_432a73
public loc_432a80
public loc_432a93
public loc_432aa2
public loc_432aca
public loc_432add
public loc_432aee
public loc_432af6
.text segment byte public use32 'CODE'
sub_4325c0:
sub esp, 02Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
fld dword ptr [edi + 048h]
fld dword ptr [edi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr ds:[unk_858fa0]
fadd dword ptr ds:[fOne]
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jnp short loc_432602
fstp st(0)
fld dword ptr ds:[unk_858ca0]
loc_432602:
mov eax, dword ptr [edi + 014h]
xor ebx, ebx
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_432611
lea ecx, [edi + 4]
loc_432611:
cmp eax, ebx
fmul dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858ccc]
fld dword ptr [ecx]
lea ecx, [eax + 030h]
fsub st(0), st(1)
fstp dword ptr [esp + 018h]
jne short loc_43262d
lea ecx, [edi + 4]
loc_43262d:
cmp eax, ebx
fld st(0)
fadd dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 028h]
jne short loc_43263f
lea ecx, [edi + 4]
loc_43263f:
cmp eax, ebx
fld dword ptr [ecx + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
je short loc_432651
add eax, 030h
jmp short loc_432654
loc_432651:
lea eax, [edi + 4]
loc_432654:
fadd dword ptr [eax + 4]
sub esp, 8
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_4326a5
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
mov dword ptr [esp + 020h], esi
jmp short loc_4326ab
loc_4326a5:
mov dword ptr [esp + 020h], ebx
mov esi, ebx
loc_4326ab:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_4326f3
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 034h], eax
jmp short loc_4326f7
loc_4326f3:
mov dword ptr [esp + 034h], ebx
loc_4326f7:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, 077h
cmp eax, ebx
jge short loc_432744
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_432748
loc_432744:
mov dword ptr [esp + 01Ch], ebx
loc_432748:
fld dword ptr [esp + 010h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebx
jge short loc_432790
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 024h], eax
jmp short loc_432794
loc_432790:
mov dword ptr [esp + 024h], ebx
loc_432794:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov eax, dword ptr [esp + 048h]
mov ecx, eax
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 050h], ecx
jae short loc_4327b6
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_4327c4
loc_4327b6:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_4327c4:
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 028h]
mov dword ptr [esp + 030h], 0C61C3F9Ah
mov dword ptr [esp + 02Ch], 0C61C3F9Ah
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4327e0:
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 044h
jp short loc_432802
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 044h
jnp near ptr loc_432922
loc_432802:
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 030h], eax
cmp ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 028h], ecx
jg short loc_4327e0
loc_432820:
cmp esi, dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], esi
jg near ptr loc_43290c
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 038h], ecx
jmp short loc_432840
loc_43283a:
mov ecx, dword ptr [esp + 038h]
mov edi, edi
loc_432840:
mov eax, dword ptr [esp + 018h]
and eax, 0Fh
add eax, ecx
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr [esp + 018h]
lea esi, [eax + eax*2]
mov eax, dword ptr [esp + 014h]
lea edx, [esp + 054h]
push edx
mov edx, dword ptr [esp + 04Ch]
push eax
push ebx
push ecx
push ebp
push edx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
push esi
call near ptr sub_42d680
mov al, byte ptr [edi + 03B9h]
add esp, 024h
cmp al, 6
je short loc_4328aa
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 040h]
push eax
mov eax, dword ptr [esp + 018h]
lea ecx, [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 04Ch]
push edx
push ebx
push eax
push ebp
push ecx
lea edx, [esi + 4]
push edi
push edx
call near ptr sub_42d7e0
add esp, 024h
loc_4328aa:
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 040h]
push eax
mov eax, dword ptr [esp + 018h]
lea ecx, [esp + 054h]
push ecx
push edx
push ebx
push eax
push ebp
lea ecx, [esi + 8]
push edi
push ecx
call near ptr sub_42d950
mov ecx, dword ptr [esp + 030h]
lea edx, [esp + 060h]
push edx
mov edx, dword ptr [esp + 038h]
lea eax, [esp + 074h]
push eax
mov eax, dword ptr [esp + 06Ch]
push ecx
push ebx
push edx
push ebp
push eax
push edi
push esi
call near ptr sub_42d680
mov eax, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 060h]
add esp, 044h
inc eax
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jle near ptr loc_43283a
mov ecx, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
loc_43290c:
mov eax, dword ptr [esp + 024h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 028h], ecx
jle near ptr loc_432820
jmp near ptr loc_4327e0
loc_432922:
fld dword ptr [esp + 04Ch]
pop edi
fsub dword ptr [esp + 044h]
pop esi
pop ebp
pop ebx
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_432953
jmp short loc_432940
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_432940:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_432940
loc_432953:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_432973
loc_432960:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_432960
loc_432973:
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 038h]
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp short loc_4329a7
mov edi, edi
loc_432990:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_432990
fst dword ptr [esp + 038h]
loc_4329a7:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_4329d7
jmp short loc_4329c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4329c0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4329c0
fst dword ptr [esp + 038h]
loc_4329d7:
fsubr dword ptr [esp + 040h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 038h]
fld st(1)
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_432a0b
loc_4329f2:
fxch st(1)
fadd dword ptr ds:[_twoPi]
fxch st(1)
fld st(1)
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4329f2
loc_432a0b:
fld st(1)
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_432a39
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_432a20:
fxch st(1)
fsub dword ptr ds:[_twoPi]
fxch st(1)
fld st(1)
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_432a20
loc_432a39:
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_432a4e
fxch st(1)
fchs
fxch st(1)
loc_432a4e:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_432a73
jmp short loc_432a60
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_432a60:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_432a60
loc_432a73:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_432a93
loc_432a80:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_432a80
loc_432a93:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_432aa2
fchs
loc_432aa2:
fld st(1)
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
jne short loc_432aca
fcom dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 041h
jne short loc_432aca
fstp st(0)
fstp st(0)
fld dword ptr [esp + 038h]
add esp, 02Ch
ret
loc_432aca:
fld st(1)
fsub st(0), st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_432add
fchs
loc_432add:
fcomp dword ptr ds:[unk_859018]
fnstsw ax
test ah, 5
jp short loc_432af6
fstp st(0)
fstp st(0)
loc_432aee:
fld dword ptr [esp + 030h]
add esp, 02Ch
ret
loc_432af6:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_432aee
fld dword ptr [esp + 040h]
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
