.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _rand:near
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_42a750:near
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858f44:byte
extern unk_858f48:byte
extern unk_858fe4:byte
public sub_42aeb0
public loc_42aecc
public loc_42aedb
public loc_42aee7
public loc_42aeea
public loc_42aef4
public loc_42af22
public loc_42af25
public loc_42af39
public loc_42af40
public loc_42af50
public loc_42af57
public loc_42af61
public loc_42af6e
public loc_42af78
public loc_42af84
public loc_42af87
public loc_42af91
public loc_42afed
public loc_42b020
public loc_42b033
public loc_42b040
public loc_42b053
public loc_42b089
public loc_42b09e
public loc_42b0b6
public loc_42b0b9
public loc_42b0d4
public loc_42b0d7
public loc_42b105
public loc_42b108
public loc_42b135
public loc_42b13b
public loc_42b199
public loc_42b1ae
public loc_42b1e2
public loc_42b1fb
public loc_42b219
public loc_42b25b
.text segment byte public use32 'CODE'
sub_42aeb0:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_42aecc
lea ebx, [eax + 4]
loc_42aecc:
mov edx, dword ptr [esi + 014h]
test edx, edx
push ebp
push edi
lea edi, [edx + 030h]
jne short loc_42aedb
lea edi, [esi + 4]
loc_42aedb:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42aee7
add ecx, 030h
jmp short loc_42aeea
loc_42aee7:
lea ecx, [eax + 4]
loc_42aeea:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42aef4
lea eax, [esi + 4]
loc_42aef4:
fld dword ptr [ebx + 4]
sub esp, 8
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_42af22
add ecx, 030h
jmp short loc_42af25
loc_42af22:
lea ecx, [eax + 4]
loc_42af25:
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
mov dword ptr [esp + 010h], ecx
je short loc_42af39
lea edx, [ebx + 030h]
mov dword ptr [esp + 014h], edx
jmp short loc_42af40
loc_42af39:
lea ecx, [esi + 4]
mov dword ptr [esp + 014h], ecx
loc_42af40:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42af50
add ecx, 030h
mov dword ptr [esp + 01Ch], ecx
jmp short loc_42af57
loc_42af50:
lea edx, [eax + 4]
mov dword ptr [esp + 01Ch], edx
loc_42af57:
test ebx, ebx
lea ebp, [ebx + 030h]
jne short loc_42af61
lea ebp, [esi + 4]
loc_42af61:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_42af6e
lea edi, [eax + 4]
loc_42af6e:
test ebx, ebx
lea edx, [ebx + 030h]
jne short loc_42af78
lea edx, [esi + 4]
loc_42af78:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42af84
add ecx, 030h
jmp short loc_42af87
loc_42af84:
lea ecx, [eax + 4]
loc_42af87:
test ebx, ebx
lea eax, [ebx + 030h]
jne short loc_42af91
lea eax, [esi + 4]
loc_42af91:
fld dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [edi + 4]
pop edi
fsub dword ptr [edx + 4]
mov edx, dword ptr [esp + 010h]
fmulp st(1), st(0)
fld dword ptr [eax]
movzx eax, byte ptr [esi + 03D8h]
fsub dword ptr [ebp]
mov dword ptr [esp + 010h], eax
fld dword ptr [ecx]
fsub dword ptr [edx]
pop ebp
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_42afed
push esi
fstp st(0)
call near ptr sub_42a750
add esp, 4
pop esi
pop ebx
add esp, 8
ret
loc_42afed:
fadd dword ptr ds:[unk_858fe4]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ebx + 010h]
push ecx
fstp dword ptr [esp + 010h]
push edx
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 014h]
add esp, 8
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_42b033
jmp short loc_42b020
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_42b020:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_42b020
loc_42b033:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_42b053
loc_42b040:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_42b040
loc_42b053:
fmul dword ptr ds:[fMinusOne]
fcom dword ptr ds:[fOne]
fst dword ptr [esi + 098Ch]
fnstsw ax
test ah, 5
jp short loc_42b089
fld st(0)
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_42b089
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_42b09e
loc_42b089:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_42b09e
fstp st(0)
fld dword ptr ds:[fOne]
loc_42b09e:
mov eax, dword ptr [esi + 041Ch]
fstp dword ptr [esi + 098Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42b0b6
add ecx, 030h
jmp short loc_42b0b9
loc_42b0b6:
lea ecx, [eax + 4]
loc_42b0b9:
fld dword ptr [ecx + 8]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esi + 09A8h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42b0d4
lea eax, [ecx + 030h]
jmp short loc_42b0d7
loc_42b0d4:
add eax, 4
loc_42b0d7:
mov edx, dword ptr [eax]
fld dword ptr [esi + 09A8h]
lea ecx, [esi + 03ECh]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
fst dword ptr [esi + 09ACh]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42b105
add eax, 030h
jmp short loc_42b108
loc_42b105:
lea eax, [esi + 4]
loc_42b108:
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_858628]
fadd dword ptr [eax + 8]
mov dword ptr [esi + 0998h], 03E99999Ah
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_42b135
fmul dword ptr ds:[unk_858b1c]
jmp short loc_42b13b
loc_42b135:
fmul dword ptr ds:[unk_858cc4]
loc_42b13b:
fadd dword ptr ds:[unk_858c24]
fstp dword ptr [esi + 0998h]
call near ptr _rand
and eax, 0Fh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858f48]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr [esi + 0998h]
fcom dword ptr ds:[fOne]
fst dword ptr [esi + 0998h]
fnstsw ax
test ah, 5
jp short loc_42b199
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_42b199
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_42b1ae
loc_42b199:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_42b1ae
fstp st(0)
fld dword ptr ds:[fOne]
loc_42b1ae:
movzx ecx, byte ptr [esi + 03D8h]
fstp dword ptr [esi + 0998h]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_42b1e2
mov dword ptr [esi + 0994h], 03F000000h
jmp short loc_42b219
loc_42b1e2:
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_42b1fb
mov dword ptr [esi + 0994h], 0BF000000h
jmp short loc_42b219
loc_42b1fb:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fstp dword ptr [esi + 0994h]
loc_42b219:
fld dword ptr ds:[unk_858ce8]
mov dword ptr [esi + 0990h], 0
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_42b25b
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [esi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esi + 0990h]
loc_42b25b:
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
