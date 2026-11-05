.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c50:byte
extern unk_858c58:byte
extern unk_858eec:byte
extern unk_96f854:byte
extern unk_96f974:byte
public sub_422760
public loc_4227e8
public loc_42282f
public loc_422834
public loc_42284f
public loc_42286f
public loc_422889
public loc_4228a3
public loc_42291b
public loc_42294e
public loc_4229a0
public loc_4229b7
public loc_4229d0
public loc_4229e7
public loc_4229f6
public loc_422a0f
public loc_422a20
public loc_422a39
public loc_422a6c
public loc_422a74
public loc_422a7c
public loc_422aa7
public loc_422aaf
public loc_422ab3
public loc_422ad0
public loc_422ae5
public loc_422b00
public loc_422b15
.text segment byte public use32 'CODE'
sub_422760:
movzx eax, word ptr [esp + 8]
mov ecx, eax
shr ecx, 0Ah
shl ecx, 2
mov edx, dword ptr [ecx + unk_96f854]
sub esp, 0Ch
test edx, edx
je near ptr loc_422b15
mov edx, dword ptr [ecx + unk_96f974]
and eax, 03FFh
imul eax, eax, 0Eh
add eax, edx
push ebx
mov bl, byte ptr [esp + 01Ch]
push esi
mov esi, eax
movsx ecx, byte ptr [esi + 8]
movsx edx, byte ptr [esi + 9]
movsx eax, bl
mov dword ptr [esp + 01Ch], eax
push edi
fild dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 020h], ecx
lea ecx, [eax + 030h]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
jne short loc_42282f
lea ecx, [edi + 4]
lea eax, [edi + 4]
loc_4227e8:
fld dword ptr [esp + 030h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 034h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov al, byte ptr [esi + 0Bh]
fstp st(0)
mov cl, al
add esp, 8
shr al, 3
and cl, 7
jne short loc_422834
and al, 7
movzx eax, al
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 020h]
jmp short loc_4228a3
loc_42282f:
add eax, 030h
jmp short loc_4227e8
loc_422834:
and al, 7
jne short loc_42284f
movzx ecx, cl
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 020h]
jmp short loc_4228a3
loc_42284f:
test bl, bl
jne short loc_42286f
movzx edx, cl
mov dword ptr [esp + 020h], edx
movzx eax, al
fild dword ptr [esp + 020h]
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 014h]
jmp short loc_422889
loc_42286f:
movzx edx, al
mov dword ptr [esp + 020h], edx
movzx eax, cl
fild dword ptr [esp + 020h]
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 014h]
loc_422889:
movzx ecx, byte ptr [esi + 0Ah]
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858eec]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
loc_4228a3:
fld dword ptr [esp + 020h]
mov eax, dword ptr [edi + 014h]
test eax, eax
fsub dword ptr ds:[unk_858c24]
fxch st(1)
lea ecx, [eax + 030h]
fsub dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 030h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 02Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 010h]
jne near ptr loc_422a6c
lea ecx, [edi + 4]
lea eax, [edi + 4]
loc_42291b:
fsub dword ptr [ecx + 4]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [edi + 014h]
fstp dword ptr [esp + 028h]
add esp, 8
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_422a74
lea ecx, [edi + 4]
lea eax, [edi + 4]
loc_42294e:
fld dword ptr [esp + 010h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fsub dword ptr [ecx]
mov edx, dword ptr [ecx]
add esp, 8
pop edi
fstp dword ptr [esp + 01Ch]
pop esi
mov dword ptr [esp + 8], edx
fsub dword ptr [ecx]
pop ebx
fld dword ptr [esp + 014h]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_4229b7
jmp short loc_4229a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4229a0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4229a0
fst dword ptr [esp + 014h]
loc_4229b7:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_4229e7
jmp short loc_4229d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4229d0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4229d0
fst dword ptr [esp + 014h]
loc_4229e7:
fld st(1)
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_422a0f
loc_4229f6:
fxch st(1)
fsub dword ptr ds:[_twoPi]
fxch st(1)
fld st(1)
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4229f6
loc_422a0f:
fld st(1)
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_422a39
mov edi, edi
loc_422a20:
fxch st(1)
fadd dword ptr ds:[_twoPi]
fxch st(1)
fld st(1)
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_422a20
loc_422a39:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_422a7c
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_422a7c
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_422aa7
fstp st(0)
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 4]
fstp dword ptr [ecx]
jmp short loc_422ab3
loc_422a6c:
add eax, 030h
jmp near ptr loc_42291b
loc_422a74:
add eax, 030h
jmp near ptr loc_42294e
loc_422a7c:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_422aaf
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_422aaf
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_422aa7
fstp st(0)
fld dword ptr [esp + 014h]
loc_422aa7:
fadd dword ptr [esp + 4]
fstp dword ptr [ecx]
jmp short loc_422ab3
loc_422aaf:
fstp st(0)
fstp st(0)
loc_422ab3:
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_422ae5
fld dword ptr [ecx]
jmp short loc_422ad0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_422ad0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_422ad0
fstp dword ptr [ecx]
loc_422ae5:
fld dword ptr [ecx]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_422b15
fld dword ptr [ecx]
jmp short loc_422b00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_422b00:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_422b00
fstp dword ptr [ecx]
loc_422b15:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
