.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern sub_50dd70:near
extern sub_517130:near
extern sub_517400:near
extern unk_85862c:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_859070:byte
extern unk_8595ec:byte
extern unk_85a994:byte
extern unk_85b328:byte
extern unk_863200:byte
extern unk_8cc488:byte
extern unk_8ccb9c:byte
extern unk_8ccba0:byte
extern unk_8ccba4:byte
extern unk_8ccbb4:byte
extern unk_8ccd78:byte
extern unk_8ccd7c:byte
extern unk_8ccd80:byte
extern unk_8ccd84:byte
extern unk_8ccd88:byte
extern unk_8ccd8c:byte
extern unk_8ccd90:byte
extern unk_8ccd94:byte
extern unk_b6ec73:byte
extern unk_b6f059:byte
extern unk_b7009c:byte
extern unk_b700a0:byte
extern unk_b700a4:byte
extern unk_b700a8:byte
extern unk_b700ac:byte
extern unk_b700b0:byte
extern unk_b700b4:byte
public _ZN4CCam26Process_DW_PlaneSpotterCamEb
public loc_51c2ee
public loc_51c316
public loc_51c350
public loc_51c44a
public loc_51c478
public loc_51c480
public loc_51c496
public loc_51c572
public loc_51c587
public loc_51c5ee
public loc_51c60f
public loc_51c624
public loc_51c65a
public loc_51c6bd
public loc_51c6c3
public loc_51c6d4
public loc_51c6db
public loc_51c6ea
public loc_51c6fd
.text segment byte public use32 'CODE'
_ZN4CCam26Process_DW_PlaneSpotterCamEb:
sub esp, 0DCh
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov edi, ecx
mov byte ptr ds:[unk_b6f059], bl
mov eax, dword ptr [edi + 021Ch]
cmp eax, ebx
mov dword ptr [esp + 038h], edi
je near ptr loc_51c6db
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
jne near ptr loc_51c6db
lea ecx, [esp + 0ACh]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 080h]
push edx
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 0B8h]
push ecx
lea edx, [esp + 098h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 03Ch]
push eax
mov ecx, edi
call near ptr sub_517130
test byte ptr ds:[unk_b700b4], 1
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jne short loc_51c2ee
or dword ptr ds:[unk_b700b4], 1
loc_51c2ee:
mov ecx, dword ptr ds:[unk_8cc488]
mov ebp, dword ptr [esp + 010h]
mov eax, 03Bh
cmp ecx, eax
jne short loc_51c316
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov edx, dword ptr ds:[unk_8ccb9c]
dec ecx
cmp edx, ecx
jae near ptr loc_51c496
loc_51c316:
mov edx, dword ptr ds:[unk_8ccbb4]
mov dword ptr ds:[unk_8cc488], eax
mov eax, dword ptr ds:[unk_8ccd94]
add edx, esi
xor edi, edi
cmp eax, ebx
mov byte ptr ds:[unk_b6ec73], bl
mov dword ptr ds:[unk_8ccba0], esi
mov dword ptr ds:[unk_8ccba4], edx
jle near ptr loc_51c480
jmp short loc_51c350
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_51c350:
fld dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fsub dword ptr ds:[unk_8ccd90]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
fld dword ptr ds:[unk_8ccd8c]
mov eax, dword ptr ds:[unk_8ccd8c]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 034h], eax
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov ecx, dword ptr ds:[unk_8ccd8c]
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fstp st(0)
fld dword ptr ds:[unk_8ccd8c]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
call near ptr _rand
push ebx
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push ebx
push ebx
fmul dword ptr ds:[unk_858c7c]
push ebx
fld dword ptr [esp + 028h]
push ebx
fsub dword ptr [esp + 024h]
push ebx
push 1
push 1
fmul st(0), st(1)
lea edx, [esp + 060h]
push edx
fadd dword ptr [esp + 034h]
lea eax, [esp + 068h]
push eax
fadd dword ptr [esp + 048h]
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 054h]
fstp dword ptr [esp + 04Ch]
push edx
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebp
fstp st(0)
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
neg al
sbb al, al
inc al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
je short loc_51c44a
mov ecx, dword ptr ds:[unk_8ccd94]
inc edi
cmp edi, ecx
jl near ptr loc_51c350
jmp short loc_51c478
loc_51c44a:
mov ecx, dword ptr [esp + 044h]
fld dword ptr [esp + 04Ch]
fadd dword ptr ds:[unk_858ca0]
mov edx, dword ptr [esp + 048h]
mov dword ptr ds:[unk_b700a8], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr ds:[unk_b700b0], ecx
fstp dword ptr ds:[unk_b700b0]
mov dword ptr ds:[unk_b700ac], edx
loc_51c478:
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_51c6d4
loc_51c480:
call near ptr _rand
mov edi, dword ptr [esp + 038h]
cmp eax, 03FFFh
setl al
mov byte ptr ds:[unk_b700a4], al
loc_51c496:
mov eax, dword ptr ds:[unk_8ccba0]
mov edx, dword ptr ds:[unk_8ccba4]
sub esi, eax
sub edx, eax
mov dword ptr [esp + 018h], esi
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr ds:[unk_b700a8]
fidiv dword ptr [esp + 018h]
mov ecx, dword ptr ds:[unk_b700ac]
mov edx, dword ptr ds:[unk_b700b0]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 014h], 0428C0000h
fstp dword ptr [esp + 010h]
fld dword ptr ds:[unk_b700a8]
fsub dword ptr [esp + 028h]
fld dword ptr ds:[unk_b700ac]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jnp near ptr loc_51c6d4
cmp byte ptr ds:[unk_b700a4], bl
je near ptr loc_51c65a
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_b700a8]
fld dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_b700ac]
fld dword ptr [esp + 030h]
fsub dword ptr ds:[unk_b700b0]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fdiv dword ptr ds:[unk_8ccd88]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_51c572
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_51c587
loc_51c572:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_51c587
fstp st(0)
fld dword ptr ds:[fOne]
loc_51c587:
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr ds:[unk_8ccd84]
fsub dword ptr ds:[unk_8ccd80]
fmulp st(1), st(0)
fadd dword ptr ds:[unk_8ccd80]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_8ccd7c]
fnstsw ax
test ah, 5
jp near ptr loc_51c65a
test byte ptr ds:[unk_b700b4], 2
jne short loc_51c5ee
or dword ptr ds:[unk_b700b4], 2
mov eax, dword ptr ds:[unk_8ccd80]
mov dword ptr ds:[unk_b700a0], eax
loc_51c5ee:
fld dword ptr [esp + 010h]
fdiv dword ptr ds:[unk_8ccd7c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_51c60f
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_51c624
loc_51c60f:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_51c624
fstp st(0)
fld dword ptr ds:[fOne]
loc_51c624:
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_b700a0]
fmulp st(1), st(0)
fadd dword ptr ds:[unk_b700a0]
fstp dword ptr [esp + 014h]
loc_51c65a:
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
push 1
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 0E4h]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 054h]
push ecx
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebp
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
mov cl, byte ptr ds:[unk_b700b4]
mov edx, dword ptr ds:[unk_8ccd78]
add esp, 030h
neg al
sbb al, al
inc al
test cl, 4
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebx
jne short loc_51c6bd
mov ecx, dword ptr ds:[unk_b700b4]
mov edi, dword ptr [esp + 038h]
or ecx, 4
mov dword ptr ds:[unk_b700b4], ecx
mov ecx, edx
jmp short loc_51c6c3
loc_51c6bd:
mov ecx, dword ptr ds:[unk_b7009c]
loc_51c6c3:
db 03Ah,0C3h ; cmp al, bl
jne short loc_51c6ea
mov edx, ecx
dec ecx
test edx, edx
mov dword ptr ds:[unk_b7009c], ecx
jne short loc_51c6fd
loc_51c6d4:
mov byte ptr ds:[unk_b6ec73], 1
loc_51c6db:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0DCh
ret 4
loc_51c6ea:
mov eax, ecx
inc ecx
cmp eax, edx
mov dword ptr ds:[unk_b7009c], ecx
jle short loc_51c6fd
mov dword ptr ds:[unk_b7009c], edx
loc_51c6fd:
mov ecx, dword ptr [esp + 010h]
push ebx
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 028h]
push eax
push 017h
mov ecx, edi
call near ptr sub_517400
test al, al
jne short loc_51c6d4
fld dword ptr [esp + 014h]
push 03F800000h
fmul dword ptr ds:[unk_85b328]
push ecx
mov ecx, dword ptr [esp + 01Ch]
lea edx, [esp + 030h]
fmul dword ptr ds:[unk_863200]
lea eax, [esp + 024h]
fsubr dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push ecx
push ebx
push edx
push eax
mov ecx, edi
call near ptr sub_50dd70
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0DCh
ret 4
db 090h
.text ends
end
