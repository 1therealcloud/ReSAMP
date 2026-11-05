.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CPathNode__GetCoors:near
extern TheCamera:byte
extern ThePaths:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern _rand:near
extern aTellObbeItHapp:byte
extern dummy_4241A0:near
extern fOne:byte
extern fZero:byte
extern gString:byte
extern sprintf:near
extern sub_420a60:near
extern sub_44d310:near
extern sub_452090:near
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858b8c:byte
extern unk_858c48:byte
extern unk_858ce8:byte
extern unk_858f80:byte
extern unk_969070:byte
extern unk_969074:byte
extern unk_969078:byte
extern unk_9690e8:byte
extern unk_9690ec:byte
extern unk_9690f0:byte
extern unk_9690f4:byte
extern unk_9690f8:byte
extern unk_9690fc:byte
extern unk_969100:byte
extern unk_969104:byte
extern unk_969106:byte
extern unk_969108:byte
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
extern unk_c0fcb5:byte
extern vector_constructor_403D60:near
public _ZN8CCarCtrl25GenerateCarCreationCoors2E7CVectorfffbffPS0_P12CNodeAddressS3_Pfbb
public loc_42423f
public loc_424252
public loc_424265
public loc_424278
public loc_424284
public loc_4242e1
public loc_4243c0
public loc_42440f
public loc_424416
public loc_424471
public loc_42448d
public loc_424495
public loc_4244a5
public loc_4244f0
public loc_424578
public loc_42458e
public loc_424592
public loc_4245f0
public loc_424606
public loc_424619
public loc_42463e
public loc_424708
public loc_424717
public loc_424751
public loc_424764
public loc_42486d
public loc_424878
public loc_4248b2
public loc_4248c5
public loc_4249ac
public loc_424a8e
public loc_424a92
public loc_424b34
public loc_424b41
public loc_424b5a
public loc_424bad
public loc_424c14
public loc_424c1d
public loc_424c65
public loc_424c80
public loc_424ca7
.text segment byte public use32 'CODE'
_ZN8CCarCtrl25GenerateCarCreationCoors2E7CVectorfffbffPS0_P12CNodeAddressS3_Pfbb:
sub esp, 0178h
mov eax, dword ptr ds:[unk_969108]
test al, 1
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 030h], 0
mov esi, 0FFFFh
jne short loc_42423f
or eax, 1
mov dword ptr ds:[unk_969108], eax
mov word ptr ds:[unk_969104], si
loc_42423f:
test al, 2
jne short loc_424252
or eax, 2
mov dword ptr ds:[unk_969108], eax
mov word ptr ds:[unk_969100], si
loc_424252:
test al, 4
jne short loc_424265
or eax, 4
mov dword ptr ds:[unk_969108], eax
mov word ptr ds:[unk_9690fc], si
loc_424265:
test al, 8
jne short loc_424278
or eax, 8
mov dword ptr ds:[unk_969108], eax
mov word ptr ds:[unk_9690f8], si
loc_424278:
test al, 010h
jne short loc_424284
or eax, 010h
mov dword ptr ds:[unk_969108], eax
loc_424284:
fld dword ptr [esp + 018Ch]
mov edi, dword ptr [esp + 0190h]
fsub dword ptr ds:[unk_9690ec]
mov ebp, dword ptr [esp + 018Ch]
fld dword ptr [esp + 0190h]
mov ebx, dword ptr [esp + 0194h]
fsub dword ptr ds:[unk_9690f0]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
je short loc_4242e1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[unk_9690e8]
jbe near ptr loc_424416
loc_4242e1:
push 1
push offset unk_969100
push offset unk_969104
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], ebx
mov ecx, offset ThePaths
call near ptr sub_452090
push 0
push offset unk_9690f8
push offset unk_9690fc
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], edi
mov ecx, offset ThePaths
mov dword ptr [edx + 8], ebx
call near ptr sub_452090
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 01388h
mov dword ptr ds:[unk_9690e8], eax
mov ax, word ptr ds:[unk_969104]
cmp ax, si
mov dword ptr ds:[unk_9690ec], ebp
mov dword ptr ds:[unk_9690f0], edi
mov dword ptr ds:[unk_9690f4], ebx
je near ptr loc_424416
movzx ecx, ax
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
je near ptr loc_424416
movzx esi, word ptr ds:[unk_969106]
imul esi, esi, 01Ch
movzx edx, word ptr [esi + eax*1 + 012h]
mov ecx, dword ptr [edx*4 + unk_96fdf4]
add esi, eax
movsx eax, word ptr [esi + 010h]
movzx eax, word ptr [ecx + eax*2]
mov ecx, eax
shr ecx, 0Ah
shl ecx, 2
mov edx, dword ptr [ecx + unk_96f854]
test edx, edx
je short loc_424416
mov edx, dword ptr [ecx + unk_96f974]
and eax, 03FFh
imul eax, eax, 0Eh
add eax, edx
mov dl, byte ptr [eax + 0Bh]
mov cl, dl
and cl, 7
cmp cl, 2
jae short loc_4243c0
and dl, 038h
cmp dl, 010h
jb short loc_42440f
loc_4243c0:
lea edx, [esp + 098h]
push edx
mov ecx, eax
call near ptr sub_420a60
fld dword ptr [eax]
fsub dword ptr [esp + 018Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 0190h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp short loc_42440f
mov al, byte ptr [esi + 019h]
and al, 030h
cmp al, 020h
mov byte ptr ds:[unk_c0fcb5], 1
jae short loc_424416
loc_42440f:
mov byte ptr ds:[unk_c0fcb5], 0
loc_424416:
call near ptr _rand
and al, 0Fh
cmp al, 4
jne short loc_424471
mov al, byte ptr [esp + 01C4h]
test al, al
jne short loc_424471
push 1
push 1
push 0
push 0
push 0
push 042480000h
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edi
lea edx, [esp + 038h]
mov dword ptr [ecx + 8], ebx
push edx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
fld dword ptr [esp + 01A8h]
fmul dword ptr ds:[unk_858ce8]
mov ebp, dword ptr [eax]
fstp dword ptr [esp + 01A8h]
jmp short loc_4244a5
loc_424471:
call near ptr _rand
test al, 3
mov al, byte ptr [esp + 01C0h]
je short loc_424495
test al, al
je short loc_42448d
mov ebp, dword ptr ds:[unk_969104]
jmp short loc_4244a5
loc_42448d:
mov ebp, dword ptr ds:[unk_9690fc]
jmp short loc_4244a5
loc_424495:
test al, al
mov ebp, dword ptr ds:[unk_969100]
jne short loc_4244a5
mov ebp, dword ptr ds:[unk_9690f8]
loc_4244a5:
db 066h,081h,0FDh,0FFh,0FFh ; cmp bp, 0xffff
mov dword ptr [esp + 020h], ebp
je near ptr loc_424b34
movzx eax, bp
mov ecx, dword ptr [eax*4 + unk_96f854]
test ecx, ecx
je near ptr loc_424b34
push offset dummy_4241A0
push 01Eh
push 4
lea ecx, [esp + 011Ch]
push ecx
call near ptr vector_constructor_403D60
mov dword ptr [esp + 0110h], ebp
mov dword ptr [esp + 024h], 1
jmp short loc_4244f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4244f0:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858f80]
fnstsw ax
test ah, 5
jp near ptr loc_424b34
movzx esi, bp
shl esi, 2
mov eax, dword ptr [esi + unk_96f854]
test eax, eax
mov dword ptr [esp + 02Ch], esi
je near ptr loc_424b34
movzx edi, word ptr [esp + 022h]
imul edi, edi, 01Ch
add edi, eax
xor edx, edx
mov dl, byte ptr [edi + 018h]
and edx, 0Fh
mov ebp, edx
mov dword ptr [esp + 01Ch], ebp
mov dword ptr ds:[unk_969078], ebp
call near ptr _rand
cdq
idiv dword ptr ds:[unk_969078]
mov dword ptr ds:[unk_969074], edx
call near ptr _rand
mov ecx, dword ptr ds:[unk_969078]
mov edx, dword ptr ds:[unk_969074]
mov ebx, eax
shr bl, 4
and bl, 1
xor eax, eax
add edx, ecx
mov byte ptr ds:[unk_969070], bl
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], edx
loc_424578:
cmp eax, ebp
jge near ptr loc_424b34
test bl, bl
je short loc_42458e
mov edx, dword ptr ds:[unk_969074]
add eax, edx
jmp short loc_424592
loc_42458e:
mov eax, dword ptr [esp + 018h]
loc_424592:
cdq
idiv ecx
movsx eax, word ptr [edi + 010h]
lea ecx, [eax + edx*1]
mov edx, dword ptr [esi + unk_96fa94]
mov ebp, dword ptr [edx + ecx*4]
movzx eax, bp
mov eax, dword ptr [eax*4 + unk_96f854]
test eax, eax
mov dword ptr [esp + 028h], ebp
je short loc_424619
mov edx, dword ptr [esi + unk_96fdf4]
movzx ecx, word ptr [edx + ecx*2]
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je short loc_424619
mov ebx, dword ptr [esp + 024h]
mov edx, ebp
shr edx, 010h
movzx esi, dx
imul esi, esi, 01Ch
add esi, eax
xor cl, cl
xor eax, eax
test ebx, ebx
jle short loc_42463e
jmp short loc_4245f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4245f0:
cmp word ptr [esp + eax*4 + 0110h], bp
jne short loc_424606
cmp word ptr [esp + eax*4 + 0112h], dx
jne short loc_424606
mov cl, 1
loc_424606:
inc eax
cmp eax, ebx
jl short loc_4245f0
test cl, cl
je short loc_42463e
mov esi, dword ptr [esp + 02Ch]
mov bl, byte ptr ds:[unk_969070]
loc_424619:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01Ch]
inc ecx
dec eax
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr ds:[unk_969078]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 014h]
jmp near ptr loc_424578
loc_42463e:
movsx edx, word ptr [edi + 8]
movsx eax, word ptr [edi + 0Ah]
mov dword ptr [esp + 01Ch], edx
movsx ecx, word ptr [esi + 8]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
movsx edx, word ptr [esi + 0Ah]
fmul dword ptr ds:[unk_858c48]
mov al, byte ptr [esi + 018h]
test al, 020h
fst dword ptr [esp + 018h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 034h]
fld dword ptr [esp + 018Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 0A4h]
fld dword ptr [esp + 0190h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 0A4h]
fmul dword ptr [esp + 0A4h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 010h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 01Ch]
fld dword ptr [esp + 018Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 0190h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 074h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 02Ch]
jne short loc_424708
test byte ptr [edi + 018h], 020h
je short loc_424717
loc_424708:
mov al, byte ptr [esp + 01C0h]
test al, al
jne near ptr loc_424a92
loc_424717:
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 01A8h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01A8h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_42486d
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_424751
fchs
loc_424751:
fstp dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_424764
fchs
loc_424764:
movsx eax, word ptr [edi + 0Ch]
fld dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
movsx ecx, word ptr [esi + 0Ch]
mov dword ptr [esp + 034h], eax
mov ebx, dword ptr [esp + 01B0h]
mov edx, ebx
fild dword ptr [esp + 034h]
push 040A00000h
push ebx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0F0h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 0B8h]
fmul st(0), st(1)
fld dword ptr [esp + 0F0h]
fmul st(0), st(2)
fld dword ptr [esp + 018h]
mov dword ptr [esp + 018h], ecx
fld dword ptr [esp + 024h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0D8h]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 070h]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 0D8h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 0B8h]
fstp dword ptr [esp + 064h]
fadd st(0), st(2)
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 078h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fxch st(1)
fadd dword ptr [esp + 01Ch]
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 020h]
fld dword ptr [esp + 064h]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fld dword ptr [esp + 068h]
mov dword ptr [edx], eax
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
fxch st(1)
fmul st(0), st(1)
mov dword ptr [edx + 4], ecx
mov ecx, offset TheCamera
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
fstp st(0)
mov dword ptr [edx + 8], eax
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_424878
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01BCh]
fmul dword ptr [esp + 014h]
fstp dword ptr [ecx]
jmp near ptr loc_4249ac
loc_42486d:
mov ebx, dword ptr [esp + 01B0h]
fstp st(0)
fstp st(0)
loc_424878:
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 01ACh]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01ACh]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_424a8e
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4248b2
fchs
loc_4248b2:
fstp dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4248c5
fchs
loc_4248c5:
lea edx, [esp + 0F8h]
fstp dword ptr [esp + 018h]
push edx
mov ecx, edi
call near ptr CPathNode__GetCoors
fld dword ptr [esp + 018h]
fmul dword ptr [eax]
mov ecx, esi
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
lea eax, [esp + 0104h]
push eax
fstp dword ptr [esp + 050h]
call near ptr CPathNode__GetCoors
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
mov ecx, ebx
fld dword ptr [esp + 014h]
push 040A00000h
fmul dword ptr [eax + 4]
push ebx
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 0E4h]
fxch st(1)
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 0F4h]
fadd dword ptr [esp + 050h]
fld dword ptr [esp + 0E4h]
fadd dword ptr [esp + 054h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 01Ch]
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 020h]
fld dword ptr [esp + 0F4h]
fmul st(0), st(1)
fstp dword ptr [esp + 058h]
mov edx, dword ptr [esp + 058h]
fxch st(2)
mov dword ptr [ecx], edx
fmul st(0), st(2)
fstp dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 05Ch]
fmul st(0), st(1)
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 060h]
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 8], edx
fstp st(0)
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
test al, al
jne near ptr loc_424a92
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01BCh]
fmul dword ptr [esp + 014h]
fstp dword ptr [eax]
loc_4249ac:
movsx ecx, word ptr [esi + 8]
movsx edx, word ptr [esi + 0Ah]
movsx eax, word ptr [edi + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [edi + 0Ah]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [edi + 0Ch]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
movsx eax, word ptr [esi + 0Ch]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 0C0h]
fsub st(0), st(2)
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 0C0h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fxch st(1)
fsub st(0), st(1)
fabs
fstp st(1)
fld dword ptr [esp + 080h]
fmul dword ptr [esp + 080h]
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fcompp
fnstsw ax
test ah, 5
jnp short loc_424a92
call near ptr _rand
test al, 8
mov edi, dword ptr [esp + 01B8h]
mov esi, dword ptr [esp + 01B4h]
je near ptr loc_424b41
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi], edx
mov dword ptr [edi], ebp
jmp near ptr loc_424b5a
loc_424a8e:
fstp st(0)
fstp st(0)
loc_424a92:
movsx ecx, word ptr [edi + 8]
movsx edx, word ptr [edi + 0Ah]
movsx eax, word ptr [esi + 8]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [esi + 0Ah]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 020h], ebp
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + eax*4 + 0110h], ebp
fmul dword ptr ds:[unk_858c48]
inc eax
cmp eax, 01Eh
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 024h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 09Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 09Ch]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 08Ch]
fmul dword ptr [esp + 08Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
jl near ptr loc_4244f0
loc_424b34:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0178h
ret
loc_424b41:
mov eax, dword ptr [esp + 020h]
fld dword ptr ds:[fOne]
mov dword ptr [esi], ebp
mov dword ptr [edi], eax
mov eax, dword ptr [esp + 01BCh]
fsub dword ptr [eax]
fstp dword ptr [eax]
loc_424b5a:
mov eax, dword ptr [edi]
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
mov ecx, dword ptr [esi]
mov dword ptr [esp + 010h], eax
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movzx edx, cx
mov ebp, dword ptr [edx*4 + unk_96f854]
mov dl, byte ptr [eax + 018h]
mov dword ptr [esp + 010h], ecx
shr ecx, 010h
imul ecx, ecx, 01Ch
add ecx, ebp
test dl, 010h
je short loc_424bad
push ecx
push eax
mov ecx, offset ThePaths
call near ptr sub_44d310
test al, al
je short loc_424bad
mov al, byte ptr [esp + 01C0h]
test al, al
jne short loc_424b34
loc_424bad:
fld dword ptr [ebx]
mov al, byte ptr [esp + 01A4h]
fsub dword ptr [esp + 018Ch]
test al, al
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 0190h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fmul dword ptr [esp + 019Ch]
fxch st(1)
fmul st(0), st(3)
fmul dword ptr [esp + 0198h]
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcomp dword ptr [esp + 01A0h]
fnstsw ax
je short loc_424c14
test ah, 041h
je short loc_424c1d
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0178h
ret
loc_424c14:
test ah, 041h
jp near ptr loc_424b34
loc_424c1d:
mov ecx, dword ptr [esi]
mov ebx, ecx
shr ebx, 010h
imul ebx, ebx, 01Ch
movzx edx, cx
mov edx, dword ptr [edx*4 + unk_96f854]
xor eax, eax
test byte ptr [edx + ebx*1 + 018h], 0Fh
mov dword ptr [esp + 024h], ecx
jbe short loc_424ca7
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [esp + 010h]
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, cx
mov ecx, dword ptr [ecx*4 + unk_96f854]
movsx edx, word ptr [ecx + edx*1 + 010h]
movzx ecx, word ptr [esi]
mov ebp, dword ptr [ecx*4 + unk_96fa94]
loc_424c65:
mov bx, word ptr [edi]
lea ecx, [edx + eax*1]
cmp word ptr [ebp + ecx*4], bx
lea ecx, [ebp + ecx*4]
jne short loc_424c80
mov cx, word ptr [ecx + 2]
cmp cx, word ptr [edi + 2]
je short loc_424ca7
loc_424c80:
mov ecx, dword ptr [esi]
mov dword ptr [esp + 024h], ecx
mov ebx, dword ptr [esp + 024h]
shr ebx, 010h
imul ebx, ebx, 01Ch
movzx ecx, cx
mov ecx, dword ptr [ecx*4 + unk_96f854]
movzx ecx, byte ptr [ecx + ebx*1 + 018h]
inc eax
and ecx, 0Fh
cmp eax, ecx
jl short loc_424c65
loc_424ca7:
movzx edx, word ptr [edi + 2]
movzx eax, word ptr [edi]
movzx ecx, word ptr [esi + 2]
push edx
movzx edx, word ptr [esi]
push eax
push ecx
push edx
push offset aTellObbeItHapp
push offset gString
call near ptr sprintf
add esp, 018h
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0178h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
