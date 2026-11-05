.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern aArrayIndexOutO:byte
extern aDivisionByZe_0:byte
extern sub_7921dc:near
extern sub_792ec5:near
extern sub_793005:near
extern sub_794e2a:near
extern sub_794f4f:near
extern sub_794fac:near
extern sub_795267:near
extern unk_859ef8:byte
extern unknown_libname_37:near
public sub_79753c
public loc_7975b3
public loc_7975f7
public loc_797624
public loc_79762e
public loc_79763f
public loc_797662
public loc_79766e
public loc_79768a
public loc_797692
public loc_7976a4
public loc_797706
public loc_797709
public loc_797738
public loc_797769
public loc_7977af
public loc_7977dd
public loc_7977fe
public loc_797853
public loc_79789a
public loc_7978b3
public loc_7978e0
public loc_797901
public loc_79792b
public loc_79794b
public loc_797951
public loc_79798f
public loc_79799f
public loc_7979b9
public loc_7979e6
public loc_797a22
public loc_797a35
public loc_797a6e
public loc_797a9e
public loc_797aac
public loc_797ab7
public loc_797ae6
public loc_797af6
public loc_797b25
public loc_797b35
public loc_797b44
public loc_797b6b
public loc_797b79
public loc_797b7b
public loc_797b88
public loc_797b8a
public loc_797ba3
public loc_797ba9
public loc_797bae
public loc_797bb4
public loc_797bbb
public loc_797bc2
public loc_797bca
public loc_797bf0
public loc_797bf8
public loc_797c1b
public loc_797c2b
public loc_797c30
public loc_797c35
public loc_797c42
public loc_797c4c
public loc_797c59
public loc_797c61
public loc_797c68
public loc_797c70
public loc_797c75
public loc_797c88
public loc_797c95
public loc_797c9e
public loc_797ca9
public loc_797cab
public loc_797cc3
public loc_797cd3
public loc_797cf9
public loc_797cfb
public loc_797d12
public loc_797d14
public loc_797d1b
public loc_797d20
public loc_797d26
.text segment byte public use32 'CODE'
sub_79753c:
push ebp
mov ebp, esp
sub esp, 028h
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov dword ptr [ebp - 4], ecx
db 0Fh,084h,0C9h,07h,00h,00h ; je 0x797d1b
cmp dword ptr [edi + 4], 0Ch
db 0Fh,085h,0BFh,07h,00h,00h ; jne 0x797d1b
mov esi, dword ptr [edi + 014h]
imul esi, dword ptr [edi + 018h]
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], esi
push dword ptr [edi + 010h]
call near ptr sub_792ec5
cmp esi, eax
db 0Fh,085h,0A2h,07h,00h,00h ; jne 0x797d1b
mov eax, dword ptr [edi + 01Ch]
cmp eax, 2
jl short loc_7975b3
cmp eax, 3
db 0Fh,08Eh,091h,07h,00h,00h ; jle 0x797d1b
cmp eax, 013h
jle short loc_7975b3
cmp eax, 015h
db 0Fh,08Eh,083h,07h,00h,00h ; jle 0x797d1b
cmp eax, 019h
db 0Fh,084h,07Ah,07h,00h,00h ; je 0x797d1b
cmp eax, 01Ah
je near ptr loc_79762e
cmp eax, 01Bh
db 0Fh,084h,068h,07h,00h,00h ; je 0x797d1b
loc_7975b3:
mov eax, dword ptr [edi + 020h]
xor esi, esi
push ebx
xor ebx, ebx
cmp eax, esi
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 020h], esi
je short loc_7975f7
cmp dword ptr [eax + 4], 0Ch
jne short loc_7975f7
mov ebx, eax
mov eax, dword ptr [ebx + 018h]
imul eax, dword ptr [ebx + 014h]
mov dword ptr [ebp - 010h], eax
shl eax, 4
push eax
mov dword ptr [ebp - 028h], ebx
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
je short loc_797624
loc_7975f7:
mov eax, dword ptr [edi + 024h]
test eax, eax
je short loc_79763f
cmp dword ptr [eax + 4], 0Ch
jne short loc_79763f
mov esi, eax
mov eax, dword ptr [esi + 018h]
imul eax, dword ptr [esi + 014h]
mov dword ptr [ebp - 020h], eax
shl eax, 4
push eax
mov dword ptr [ebp - 018h], esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 0Ch], eax
jne short loc_79763f
loc_797624:
mov esi, 08007000Eh
db 0E9h,0CDh,06h,00h,00h ; jmp 0x797cfb
loc_79762e:
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
push edi
call near ptr sub_795267
db 0E9h,0E1h,06h,00h,00h ; jmp 0x797d20
loc_79763f:
cmp dword ptr [edi + 028h], 0
je short loc_79766e
test ebx, ebx
je short loc_797662
push dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
push ebx
call near ptr sub_79753c
mov esi, eax
test esi, esi
db 0Fh,08Ch,09Ch,06h,00h,00h ; jl 0x797cfb
mov esi, dword ptr [ebp - 018h]
loc_797662:
test esi, esi
je short loc_7976a4
push dword ptr [ebp - 0Ch]
push dword ptr [ebp - 018h]
jmp short loc_797692
loc_79766e:
test esi, esi
je short loc_79768a
push dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 4]
push dword ptr [ebp - 018h]
call near ptr sub_79753c
mov esi, eax
test esi, esi
db 0Fh,08Ch,071h,06h,00h,00h ; jl 0x797cfb
loc_79768a:
test ebx, ebx
je short loc_7976a4
push dword ptr [ebp - 8]
push ebx
loc_797692:
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79753c
mov esi, eax
test esi, esi
db 0Fh,08Ch,057h,06h,00h,00h ; jl 0x797cfb
loc_7976a4:
mov eax, dword ptr [edi + 01Ch]
xor esi, esi
cmp eax, esi
jl near ptr loc_797aac
xor edx, edx
inc edx
cmp eax, edx
jle near ptr loc_7978e0
cmp eax, 016h
je near ptr loc_797853
cmp eax, 017h
je near ptr loc_797769
cmp eax, 018h
jne near ptr loc_797aac
cmp dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 020h], esi
db 0Fh,086h,016h,06h,00h,00h ; jbe 0x797cf9
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
shl eax, 4
lea ebx, [edi + 030h]
mov edi, dword ptr [ebp - 0Ch]
add eax, edi
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ebp - 8]
sub eax, edi
sub ecx, edi
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 024h], ecx
jmp short loc_797709
loc_797706:
mov eax, dword ptr [ebp - 028h]
loc_797709:
mov ecx, dword ptr [ebp - 4]
push ebx
add eax, edi
push eax
lea eax, [ebp - 01Ch]
push eax
call near ptr sub_793005
mov esi, eax
test esi, esi
db 0Fh,08Ch,0D8h,05h,00h,00h ; jl 0x797cfb
fld qword ptr [ebp - 01Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
mov eax, edi
jp short loc_797738
mov eax, dword ptr [ebp + 8]
loc_797738:
mov ecx, dword ptr [ebp - 4]
push ebx
push eax
mov eax, dword ptr [ebp - 024h]
add eax, edi
push eax
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,0A9h,05h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add dword ptr [ebp + 8], 010h
add edi, 010h
cmp eax, dword ptr [ebp - 010h]
jb short loc_797706
db 0E9h,090h,05h,00h,00h ; jmp 0x797cf9
loc_797769:
mov eax, dword ptr [edi + 024h]
mov ecx, dword ptr [eax + 4]
cmp ecx, 0Dh
jne short loc_7977dd
mov ecx, dword ptr [ebp - 4]
lea ebx, [edi + 030h]
push ebx
add eax, 010h
push eax
lea eax, [ebp - 028h]
push eax
call near ptr sub_794f4f
mov esi, eax
test esi, esi
db 0Fh,08Ch,069h,05h,00h,00h ; jl 0x797cfb
and dword ptr [ebp - 020h], 0
cmp dword ptr [ebp + 8], 0
db 0Fh,086h,059h,05h,00h,00h ; jbe 0x797cf9
mov edi, dword ptr [ebp - 028h]
mov eax, dword ptr [ebp + 0Ch]
shl edi, 4
add edi, dword ptr [ebp - 8]
mov dword ptr [ebp + 0Ch], eax
loc_7977af:
mov ecx, dword ptr [ebp - 4]
push ebx
push edi
push dword ptr [ebp + 0Ch]
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,035h,05h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add dword ptr [ebp + 0Ch], 010h
add edi, 010h
cmp eax, dword ptr [ebp + 8]
jb short loc_7977af
db 0E9h,01Ch,05h,00h,00h ; jmp 0x797cf9
loc_7977dd:
cmp ecx, edx
db 0Fh,085h,02Fh,05h,00h,00h ; jne 0x797d14
and dword ptr [ebp - 020h], 0
cmp dword ptr [ebp + 8], 0
mov ebx, eax
db 0Fh,086h,04h,05h,00h,00h ; jbe 0x797cf9
mov eax, dword ptr [ebp + 0Ch]
add edi, 030h
mov dword ptr [ebp + 0Ch], eax
loc_7977fe:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 4]
push edi
add eax, 010h
push eax
lea eax, [ebp - 028h]
push eax
call near ptr sub_794f4f
mov esi, eax
test esi, esi
db 0Fh,08Ch,0DFh,04h,00h,00h ; jl 0x797cfb
mov eax, dword ptr [ebp - 028h]
mov ecx, dword ptr [ebp - 4]
shl eax, 4
add eax, dword ptr [ebp - 8]
push edi
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,0BFh,04h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add dword ptr [ebp + 0Ch], 010h
cmp eax, dword ptr [ebp + 8]
mov ebx, dword ptr [ebx + 0Ch]
jb short loc_7977fe
db 0E9h,0A6h,04h,00h,00h ; jmp 0x797cf9
loc_797853:
mov ecx, dword ptr [ebp - 4]
add edi, 030h
push edi
push dword ptr [ebp - 0Ch]
lea eax, [ebp - 028h]
push eax
mov dword ptr [ebp - 018h], edi
call near ptr sub_794f4f
mov esi, eax
test esi, esi
db 0Fh,08Ch,088h,04h,00h,00h ; jl 0x797cfb
mov eax, dword ptr [ebp - 028h]
imul eax, dword ptr [ebp + 8]
cmp eax, dword ptr [ebp - 010h]
jb short loc_79789a
push offset aArrayIndexOutO
push 0BD6h
push edi
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
db 0E9h,07Ah,04h,00h,00h ; jmp 0x797d14
loc_79789a:
and dword ptr [ebp - 020h], 0
cmp dword ptr [ebp + 8], 0
db 0Fh,086h,051h,04h,00h,00h ; jbe 0x797cf9
mov ebx, dword ptr [ebp + 0Ch]
shl eax, 4
add eax, dword ptr [ebp - 8]
mov edi, eax
loc_7978b3:
push dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 4]
push edi
push ebx
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,031h,04h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add edi, 010h
add ebx, 010h
cmp eax, dword ptr [ebp + 8]
jb short loc_7978b3
db 0E9h,019h,04h,00h,00h ; jmp 0x797cf9
loc_7978e0:
cmp ebx, esi
je near ptr loc_7979e6
mov eax, dword ptr [ebp - 010h]
cmp eax, edx
jne short loc_79792b
cmp dword ptr [ebp + 8], esi
mov dword ptr [ebp - 020h], esi
db 0Fh,086h,0FEh,03h,00h,00h ; jbe 0x797cf9
lea ebx, [edi + 030h]
mov edi, dword ptr [ebp + 0Ch]
loc_797901:
mov ecx, dword ptr [ebp - 4]
push ebx
push dword ptr [ebp - 8]
push edi
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,0E3h,03h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add edi, 010h
cmp eax, dword ptr [ebp + 8]
jb short loc_797901
db 0E9h,0CEh,03h,00h,00h ; jmp 0x797cf9
loc_79792b:
cmp dword ptr [ebp + 8], eax
je short loc_79799f
mov ecx, dword ptr [edi + 014h]
cmp ecx, dword ptr [ebx + 014h]
ja short loc_79799f
mov eax, dword ptr [edi + 018h]
cmp eax, dword ptr [ebx + 018h]
ja short loc_79799f
cmp ecx, esi
mov dword ptr [ebp + 8], esi
db 0Fh,086h,0AEh,03h,00h,00h ; jbe 0x797cf9
loc_79794b:
xor ebx, ebx
test eax, eax
jbe short loc_79798f
loc_797951:
imul eax, dword ptr [ebp + 8]
lea ecx, [edi + 030h]
push ecx
mov ecx, dword ptr [ebp - 028h]
mov ecx, dword ptr [ecx + 018h]
imul ecx, dword ptr [ebp + 8]
add ecx, ebx
shl ecx, 4
add ecx, dword ptr [ebp - 8]
add eax, ebx
shl eax, 4
add eax, dword ptr [ebp + 0Ch]
push ecx
mov ecx, dword ptr [ebp - 4]
push eax
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,074h,03h,00h,00h ; jl 0x797cfb
mov eax, dword ptr [edi + 018h]
inc ebx
cmp ebx, eax
jb short loc_797951
loc_79798f:
inc dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [edi + 014h]
jb short loc_79794b
db 0E9h,05Ah,03h,00h,00h ; jmp 0x797cf9
loc_79799f:
cmp dword ptr [ebp + 8], esi
mov dword ptr [ebp - 020h], esi
db 0Fh,086h,04Eh,03h,00h,00h ; jbe 0x797cf9
mov ebx, dword ptr [ebp - 8]
add edi, 030h
mov dword ptr [ebp - 018h], edi
mov edi, dword ptr [ebp + 0Ch]
sub ebx, edi
loc_7979b9:
push dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 4]
lea eax, [ebx + edi*1]
push eax
push edi
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,028h,03h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add edi, 010h
cmp eax, dword ptr [ebp + 8]
jb short loc_7979b9
db 0E9h,013h,03h,00h,00h ; jmp 0x797cf9
loc_7979e6:
mov eax, dword ptr [edi + 020h]
cmp eax, esi
db 0Fh,084h,023h,03h,00h,00h ; je 0x797d14
cmp dword ptr [eax + 4], 0Dh
jne short loc_797a22
add eax, 010h
cmp dword ptr [eax], 6
db 0Fh,084h,011h,03h,00h,00h ; je 0x797d14
mov ecx, dword ptr [ebp - 4]
add edi, 030h
push edi
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,0DEh,02h,00h,00h ; jl 0x797cfb
db 0E9h,0D7h,02h,00h,00h ; jmp 0x797cf9
loc_797a22:
cmp eax, esi
db 0Fh,084h,0EAh,02h,00h,00h ; je 0x797d14
cmp dword ptr [eax + 4], edx
db 0Fh,085h,0E1h,02h,00h,00h ; jne 0x797d14
mov ebx, eax
loc_797a35:
mov eax, dword ptr [ebx + 8]
cmp eax, esi
je short loc_797a9e
cmp dword ptr [eax + 4], 0Dh
jne short loc_797a6e
add eax, 010h
cmp dword ptr [eax], 6
db 0Fh,084h,0C6h,02h,00h,00h ; je 0x797d14
lea ecx, [edi + 030h]
push ecx
mov ecx, dword ptr [ebp - 4]
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_794e2a
mov esi, eax
test esi, esi
db 0Fh,08Ch,093h,02h,00h,00h ; jl 0x797cfb
add dword ptr [ebp + 0Ch], 010h
jmp short loc_797a9e
loc_797a6e:
cmp eax, esi
je short loc_797a9e
cmp dword ptr [eax + 4], 0Ch
jne short loc_797a9e
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
push eax
call near ptr sub_79753c
mov esi, eax
test esi, esi
db 0Fh,08Ch,06Dh,02h,00h,00h ; jl 0x797cfb
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [eax + 018h]
imul ecx, dword ptr [eax + 014h]
shl ecx, 4
add dword ptr [ebp + 0Ch], ecx
loc_797a9e:
mov ebx, dword ptr [ebx + 0Ch]
xor esi, esi
cmp ebx, esi
jne short loc_797a35
db 0E9h,04Dh,02h,00h,00h ; jmp 0x797cf9
loc_797aac:
cmp dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 024h], esi
jbe short loc_797ae6
mov edx, dword ptr [ebp - 8]
loc_797ab7:
mov ecx, dword ptr [ebp - 4]
lea eax, [edi + 030h]
push eax
push edx
lea eax, [edx + 8]
push eax
call near ptr sub_793005
mov esi, eax
test esi, esi
db 0Fh,08Ch,029h,02h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 024h]
mov dword ptr [edx], 3
add edx, 010h
cmp eax, dword ptr [ebp - 010h]
jb short loc_797ab7
loc_797ae6:
and dword ptr [ebp - 024h], 0
cmp dword ptr [ebp - 020h], 0
jbe short loc_797b25
mov edx, dword ptr [ebp - 0Ch]
lea ebx, [edi + 030h]
loc_797af6:
mov ecx, dword ptr [ebp - 4]
push ebx
push edx
lea eax, [edx + 8]
push eax
call near ptr sub_793005
mov esi, eax
test esi, esi
db 0Fh,08Ch,0EDh,01h,00h,00h ; jl 0x797cfb
inc dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 024h]
mov dword ptr [edx], 3
add edx, 010h
cmp eax, dword ptr [ebp - 020h]
jb short loc_797af6
mov ebx, dword ptr [ebp - 028h]
loc_797b25:
test ebx, ebx
mov eax, dword ptr [ebp + 8]
je short loc_797b35
cmp dword ptr [ebp - 010h], eax
db 0Fh,085h,0DFh,01h,00h,00h ; jne 0x797d14
loc_797b35:
cmp dword ptr [ebp - 018h], 0
je short loc_797b44
cmp dword ptr [ebp - 020h], eax
db 0Fh,085h,0D0h,01h,00h,00h ; jne 0x797d14
loc_797b44:
and dword ptr [ebp - 020h], 0
test eax, eax
db 0Fh,086h,073h,01h,00h,00h ; jbe 0x797cc3
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
sub ecx, eax
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [ebp + 0Ch]
sub ecx, eax
lea esi, [eax + 8]
mov dword ptr [ebp - 024h], ecx
mov ebx, 0BD9h
loc_797b6b:
cmp dword ptr [ebp - 8], 0
je short loc_797b79
mov eax, dword ptr [ebp - 028h]
fld qword ptr [esi + eax*1]
jmp short loc_797b7b
loc_797b79:
fldz
loc_797b7b:
cmp dword ptr [ebp - 0Ch], 0
fst qword ptr [ebp - 014h]
je short loc_797b88
fld qword ptr [esi]
jmp short loc_797b8a
loc_797b88:
fldz
loc_797b8a:
mov eax, dword ptr [edi + 01Ch]
fstp qword ptr [ebp - 01Ch]
add eax, -4
cmp eax, 0Fh
db 0Fh,087h,076h,01h,00h,00h ; ja 0x797d12
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x797d26]
dd offset loc_797d26
loc_797ba3:
fcomp qword ptr ds:[unk_859ef8]
loc_797ba9:
fnstsw ax
test ah, 044h
loc_797bae:
jnp near ptr loc_797ca9
loc_797bb4:
fldz
jmp near ptr loc_797cab
loc_797bbb:
fchs
jmp near ptr loc_797cab
loc_797bc2:
fmul qword ptr [ebp - 01Ch]
jmp near ptr loc_797cab
loc_797bca:
fldz
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 044h
jp short loc_797bf0
push offset aDivisionByZe_0
fstp st(0)
push ebx
lea eax, [edi + 030h]
push eax
push dword ptr [ebp - 4]
call near ptr sub_7921dc
fld qword ptr [ebp - 014h]
add esp, 010h
loc_797bf0:
fdiv qword ptr [ebp - 01Ch]
jmp near ptr loc_797cab
loc_797bf8:
fstp st(0)
fldz
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 044h
jp short loc_797c1b
push offset aDivisionByZe_0
push ebx
lea eax, [edi + 030h]
push eax
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 010h
loc_797c1b:
fld qword ptr [ebp - 014h]
fld qword ptr [ebp - 01Ch]
call near ptr unknown_libname_37
jmp near ptr loc_797cab
loc_797c2b:
fadd qword ptr [ebp - 01Ch]
jmp short loc_797cab
loc_797c30:
fsub qword ptr [ebp - 01Ch]
jmp short loc_797cab
loc_797c35:
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 5
jmp near ptr loc_797bae
loc_797c42:
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 041h
jmp short loc_797c61
loc_797c4c:
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 041h
jmp near ptr loc_797bae
loc_797c59:
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 1
loc_797c61:
je short loc_797ca9
jmp near ptr loc_797bb4
loc_797c68:
fcomp qword ptr [ebp - 01Ch]
jmp near ptr loc_797ba9
loc_797c70:
fcomp qword ptr [ebp - 01Ch]
jmp short loc_797c9e
loc_797c75:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_797bb4
jmp short loc_797c95
loc_797c88:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_797ca9
loc_797c95:
fld qword ptr [ebp - 01Ch]
fcomp qword ptr ds:[unk_859ef8]
loc_797c9e:
fnstsw ax
test ah, 044h
jnp near ptr loc_797bb4
loc_797ca9:
fld1
loc_797cab:
mov eax, dword ptr [ebp - 024h]
inc dword ptr [ebp - 020h]
fstp qword ptr [esi + eax*1]
mov eax, dword ptr [ebp - 020h]
add esi, 010h
cmp eax, dword ptr [ebp + 8]
db 0Fh,082h,0A8h,0FEh,0FFh,0FFh ; jb 0x797b6b
loc_797cc3:
and dword ptr [ebp - 028h], 0
cmp dword ptr [ebp + 8], 0
jbe short loc_797cf9
lea ebx, [edi + 030h]
mov edi, dword ptr [ebp + 0Ch]
loc_797cd3:
fld qword ptr [edi + 8]
push ebx
push ecx
push ecx
mov ecx, dword ptr [ebp - 4]
fstp qword ptr [esp]
push edi
call near ptr sub_794fac
mov esi, eax
test esi, esi
jl short loc_797cfb
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
add edi, 010h
cmp eax, dword ptr [ebp + 8]
jb short loc_797cd3
loc_797cf9:
xor esi, esi
loc_797cfb:
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
pop ecx
mov eax, esi
pop ebx
jmp short loc_797d20
loc_797d12:
fstp st(0)
loc_797d14:
mov esi, 080004005h
jmp short loc_797cfb
loc_797d1b:
mov eax, 080004005h
loc_797d20:
pop edi
pop esi
leave
ret 8
loc_797d26:
dd offset loc_797ba3
dd offset loc_797bbb
dd offset loc_797cab
dd offset loc_797bc2
dd offset loc_797bca
dd offset loc_797bf8
dd offset loc_797c2b
dd offset loc_797c30
dd offset loc_797c35
dd offset loc_797c42
dd offset loc_797c4c
dd offset loc_797c59
dd offset loc_797c68
dd offset loc_797c70
dd offset loc_797c75
dd offset loc_797c88
.text ends
end
