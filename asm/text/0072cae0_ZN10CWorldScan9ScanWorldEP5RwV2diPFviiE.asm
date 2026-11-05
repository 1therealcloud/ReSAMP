.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ExtraBlocksX:byte
extern ExtraBlocksY:byte
extern NumExtraBlocks:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern __ftol2:near
extern _ceil:near
extern _floor:near
extern _twoPi:byte
extern fZero:byte
extern unk_c8159c:byte
extern unk_c815ac:byte
public _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
public loc_72cb23
public loc_72cb30
public loc_72cb60
public loc_72cb78
public loc_72cb81
public loc_72cb8d
public loc_72cba3
public loc_72cbc0
public loc_72cbd1
public loc_72cbe1
public loc_72cbf3
public loc_72cc04
public loc_72cc11
public loc_72cc20
public loc_72cc2f
public loc_72cc37
public loc_72cc64
public loc_72cc80
public loc_72ccc0
public loc_72ccd3
public loc_72cce0
public loc_72ccf3
public loc_72cd06
public loc_72cd08
public loc_72cd14
public loc_72cd4f
public loc_72cd90
public loc_72cda5
public loc_72cdbc
public loc_72cdd2
public loc_72cde9
public loc_72cdff
public loc_72ce16
public loc_72ce2b
public loc_72ce42
public loc_72ce50
public loc_72ce54
public loc_72ce69
public loc_72ce80
public loc_72ce85
public loc_72cec0
public loc_72ced1
public loc_72cefb
public loc_72cf3d
public loc_72cf47
public loc_72cf55
public loc_72cf7f
public loc_72cfc1
public loc_72d08e
public loc_72d0d7
public loc_72d0f0
public loc_72d102
public loc_72d130
public loc_72d18e
public loc_72d1a2
public loc_72d1a7
public loc_72d1b8
public loc_72d222
public loc_72d22a
public loc_72d240
public loc_72d252
public loc_72d28e
public loc_72d329
public loc_72d330
public loc_72d355
public loc_72d376
public loc_72d380
public loc_72d38d
public loc_72d395
public loc_72d39b
public loc_72d3ac
public loc_72d3f9
public loc_72d401
public loc_72d420
public loc_72d437
public loc_72d473
public loc_72d50a
public loc_72d510
public loc_72d538
public loc_72d559
public loc_72d566
public loc_72d56e
public loc_72d574
public loc_72d585
public loc_72d593
public loc_72d5a1
public loc_72d5c0
public loc_72d5ca
.text segment byte public use32 'CODE'
_ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 05Ch
push ebx
mov ebx, dword ptr [ebp + 0Ch]
lea eax, [ebx - 1]
test eax, eax
push esi
push edi
mov byte ptr [esp + 038h], 0
mov byte ptr [esp + 039h], 0
mov byte ptr [esp + 03Ah], 0
mov byte ptr [esp + 03Bh], 0
mov byte ptr [esp + 03Ch], 0
jle near ptr loc_72cba3
mov edx, dword ptr [ebp + 8]
mov ecx, 1
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 030h], edx
loc_72cb23:
cmp ecx, ebx
jge short loc_72cb8d
mov edi, eax
lea esi, [edx + 014h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_72cb30:
mov eax, dword ptr [ebp + 8]
fld dword ptr [edx]
fcomp dword ptr [eax + ecx*8]
fnstsw ax
test ah, 044h
jp short loc_72cb81
mov eax, dword ptr [ebp + 8]
fld dword ptr [edx + 4]
fcomp dword ptr [eax + ecx*8 + 4]
fnstsw ax
test ah, 044h
jp short loc_72cb81
cmp ecx, edi
jge short loc_72cb78
mov edx, edi
mov eax, esi
sub edx, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_72cb60:
mov ebx, dword ptr [eax - 4]
mov dword ptr [eax - 0Ch], ebx
mov ebx, dword ptr [eax]
mov dword ptr [eax - 8], ebx
add eax, 8
dec edx
jne short loc_72cb60
mov ebx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [esp + 030h]
loc_72cb78:
dec ebx
dec edi
dec ecx
mov dword ptr [ebp + 0Ch], ebx
sub esi, 8
loc_72cb81:
inc ecx
add esi, 8
cmp ecx, ebx
jl short loc_72cb30
mov ecx, dword ptr [esp + 034h]
loc_72cb8d:
inc ecx
add edx, 8
lea eax, [ebx - 1]
lea esi, [ecx - 1]
cmp esi, eax
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 030h], edx
jl short loc_72cb23
loc_72cba3:
mov ecx, dword ptr [ebp + 8]
fld dword ptr [ecx + 4]
lea edx, [ebx - 1]
xor edi, edi
cmp edx, 4
mov esi, 1
jl short loc_72cc11
mov edx, 4
add ecx, 014h
loc_72cbc0:
fcom dword ptr [ecx - 8]
fnstsw ax
test ah, 041h
jne short loc_72cbd1
fstp st(0)
mov edi, esi
fld dword ptr [ecx - 8]
loc_72cbd1:
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_72cbe1
fstp st(0)
lea edi, [edx - 2]
fld dword ptr [ecx]
loc_72cbe1:
fcom dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_72cbf3
fstp st(0)
lea edi, [edx - 1]
fld dword ptr [ecx + 8]
loc_72cbf3:
fcom dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_72cc04
fstp st(0)
mov edi, edx
fld dword ptr [ecx + 010h]
loc_72cc04:
add edx, 4
add esi, 4
add ecx, 020h
cmp edx, ebx
jl short loc_72cbc0
loc_72cc11:
cmp esi, ebx
jge short loc_72cc37
mov eax, dword ptr [ebp + 8]
lea ecx, [eax + esi*8 + 4]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_72cc20:
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_72cc2f
fstp st(0)
mov edi, esi
fld dword ptr [ecx]
loc_72cc2f:
inc esi
add ecx, 8
cmp esi, ebx
jl short loc_72cc20
loc_72cc37:
mov eax, dword ptr [ebp + 8]
fstp st(0)
fld dword ptr [eax + edi*8]
mov byte ptr [esp + edi*1 + 038h], 1
mov ebx, dword ptr [esp + 038h]
fstp dword ptr [esp + 040h]
fld dword ptr [eax + edi*8 + 4]
mov dword ptr [esp + 020h], 1
fstp dword ptr [esp + 044h]
mov dword ptr [esp + 030h], 0
loc_72cc64:
mov eax, dword ptr [ebp + 0Ch]
xor esi, esi
test eax, eax
mov dword ptr [esp + 034h], 047C34FF3h
jle near ptr loc_72cd14
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72cc80:
cmp esi, edi
je near ptr loc_72cd08
mov eax, dword ptr [ebp + 8]
fld dword ptr [eax + esi*8 + 4]
sub esp, 8
fsub dword ptr [eax + edi*8 + 4]
fstp dword ptr [esp + 4]
fld dword ptr [eax + esi*8]
fsub dword ptr [eax + edi*8]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 038h]
add esp, 8
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72ccd3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_72ccc0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_72ccc0
loc_72ccd3:
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 1
jne short loc_72ccf3
loc_72cce0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 1
je short loc_72cce0
loc_72ccf3:
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp short loc_72cd06
fstp dword ptr [esp + 034h]
mov ebx, esi
jmp short loc_72cd08
loc_72cd06:
fstp st(0)
loc_72cd08:
mov eax, dword ptr [ebp + 0Ch]
inc esi
cmp esi, eax
jl near ptr loc_72cc80
loc_72cd14:
mov al, byte ptr [esp + ebx*1 + 038h]
test al, al
jne short loc_72cd4f
mov ecx, dword ptr [ebp + 8]
fld dword ptr [esp + 034h]
mov eax, dword ptr [esp + 020h]
fadd dword ptr [esp + 030h]
mov edx, dword ptr [ecx + ebx*8]
mov ecx, dword ptr [ecx + ebx*8 + 4]
mov dword ptr [esp + eax*8 + 040h], edx
fstp dword ptr [esp + 030h]
mov dword ptr [esp + eax*8 + 044h], ecx
inc eax
mov byte ptr [esp + ebx*1 + 038h], 1
mov dword ptr [esp + 020h], eax
mov edi, ebx
jmp near ptr loc_72cc64
loc_72cd4f:
mov esi, dword ptr [esp + 020h]
cmp esi, 3
jl near ptr loc_72d5ca
mov edx, dword ptr [esp + 044h]
fld dword ptr [esp + 044h]
lea eax, [esi - 1]
xor edi, edi
cmp eax, 4
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 010h], 0270Fh
mov dword ptr [esp + 0Ch], 0FFFFD8F1h
mov ecx, 1
jl near ptr loc_72ce50
mov edx, 4
loc_72cd90:
fcom dword ptr [esp + ecx*8 + 044h]
fnstsw ax
test ah, 041h
jne short loc_72cda5
fstp st(0)
mov edi, ecx
fld dword ptr [esp + ecx*8 + 044h]
jmp short loc_72cdbc
loc_72cda5:
fld dword ptr [esp + ecx*8 + 044h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_72cdbc
mov eax, dword ptr [esp + ecx*8 + 044h]
mov dword ptr [esp + 018h], eax
loc_72cdbc:
fcom dword ptr [esp + ecx*8 + 04Ch]
fnstsw ax
test ah, 041h
jne short loc_72cdd2
fstp st(0)
lea edi, [edx - 2]
fld dword ptr [esp + ecx*8 + 04Ch]
jmp short loc_72cde9
loc_72cdd2:
fld dword ptr [esp + ecx*8 + 04Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_72cde9
mov eax, dword ptr [esp + ecx*8 + 04Ch]
mov dword ptr [esp + 018h], eax
loc_72cde9:
fcom dword ptr [esp + ecx*8 + 054h]
fnstsw ax
test ah, 041h
jne short loc_72cdff
fstp st(0)
lea edi, [edx - 1]
fld dword ptr [esp + ecx*8 + 054h]
jmp short loc_72ce16
loc_72cdff:
fld dword ptr [esp + ecx*8 + 054h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_72ce16
mov eax, dword ptr [esp + ecx*8 + 054h]
mov dword ptr [esp + 018h], eax
loc_72ce16:
fcom dword ptr [esp + ecx*8 + 05Ch]
fnstsw ax
test ah, 041h
jne short loc_72ce2b
fstp st(0)
mov edi, edx
fld dword ptr [esp + ecx*8 + 05Ch]
jmp short loc_72ce42
loc_72ce2b:
fld dword ptr [esp + ecx*8 + 05Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_72ce42
mov eax, dword ptr [esp + ecx*8 + 05Ch]
mov dword ptr [esp + 018h], eax
loc_72ce42:
add edx, 4
add ecx, 4
cmp edx, esi
jl near ptr loc_72cd90
loc_72ce50:
cmp ecx, esi
jge short loc_72ce85
loc_72ce54:
fcom dword ptr [esp + ecx*8 + 044h]
fnstsw ax
test ah, 041h
jne short loc_72ce69
fstp st(0)
mov edi, ecx
fld dword ptr [esp + ecx*8 + 044h]
jmp short loc_72ce80
loc_72ce69:
fld dword ptr [esp + ecx*8 + 044h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_72ce80
mov edx, dword ptr [esp + ecx*8 + 044h]
mov dword ptr [esp + 018h], edx
loc_72ce80:
inc ecx
cmp ecx, esi
jl short loc_72ce54
loc_72ce85:
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 020h]
fstp qword ptr [esp]
mov dword ptr [esp + 030h], eax
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 034h], eax
mov esi, edi
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72cec0:
inc eax
mov ebx, esi
dec esi
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 01Ch], ebx
jns short loc_72ced1
lea esi, [ecx - 1]
loc_72ced1:
fild dword ptr [esp + 010h]
fcomp dword ptr [esp + ebx*8 + 040h]
fnstsw ax
test ah, 041h
jne short loc_72cefb
fld dword ptr [esp + ebx*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
loc_72cefb:
fld dword ptr [esp + esi*8 + 044h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
fstp dword ptr [esp + 040h]
fld dword ptr [esp + ebx*8 + 04Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 038h]
mov ebx, eax
call near ptr __ftol2
cmp ebx, eax
jne short loc_72cf3d
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 020h]
cmp eax, ecx
jl short loc_72cec0
loc_72cf3d:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 02Ch], esi
xor eax, eax
loc_72cf47:
inc eax
mov ebx, edi
inc edi
cmp edi, ecx
mov dword ptr [esp + 030h], eax
jne short loc_72cf55
xor edi, edi
loc_72cf55:
fild dword ptr [esp + 0Ch]
fcomp dword ptr [esp + ebx*8 + 040h]
fnstsw ax
test ah, 5
jp short loc_72cf7f
fld dword ptr [esp + ebx*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
loc_72cf7f:
fld dword ptr [esp + edi*8 + 044h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
fstp dword ptr [esp + 040h]
fld dword ptr [esp + ebx*8 + 04Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 038h]
mov esi, eax
call near ptr __ftol2
cmp esi, eax
jne short loc_72cfc1
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 020h]
cmp eax, ecx
jl short loc_72cf47
loc_72cfc1:
fld dword ptr [esp + edi*8 + 040h]
lea esi, [esp + ebx*8 + 040h]
fsub dword ptr [esi]
mov dword ptr [esp + 030h], edi
fld dword ptr [esp + edi*8 + 044h]
lea edi, [esp + ebx*8 + 044h]
fsub dword ptr [esi + 4]
sub esp, 8
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [edi]
fstp qword ptr [esp]
call near ptr _ceil
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 034h]
fsub dword ptr [edi]
lea edi, [esp + ecx*8 + 04Ch]
fmul dword ptr [esp + 020h]
fadd dword ptr [esi]
lea esi, [esp + ecx*8 + 048h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + eax*8 + 048h]
fsub dword ptr [esi]
fld dword ptr [esp + eax*8 + 04Ch]
fsub dword ptr [esi + 4]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi]
fstp qword ptr [esp]
call near ptr _ceil
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 030h]
fsub dword ptr [edi]
add esp, 8
cmp ecx, eax
fmul dword ptr [esp + 014h]
fadd dword ptr [esi]
fstp dword ptr [esp + 01Ch]
je near ptr loc_72d0d7
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72d08e
fld dword ptr [esp + 01Ch]
fstp qword ptr [esp + 038h]
mov esi, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 010h], eax
jle short loc_72d08e
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
loc_72d08e:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_72d0d7
fld dword ptr [esp + 024h]
fstp qword ptr [esp + 038h]
mov esi, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 0Ch], eax
jge short loc_72d0d7
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
loc_72d0d7:
mov ecx, dword ptr [esp + 034h]
cmp dword ptr [esp + 028h], ecx
jg near ptr loc_72d593
jmp short loc_72d0f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_72d0f0:
mov esi, dword ptr [esp + 010h]
cmp esi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 038h], esi
jg near ptr loc_72d1b8
loc_72d102:
mov edx, dword ptr [esp + 028h]
push edx
push esi
call dword ptr [ebp + 010h]
mov eax, dword ptr ds:[NumExtraBlocks]
add esp, 8
xor ecx, ecx
test eax, eax
jle near ptr loc_72d1a7
lea edx, [eax - 1]
mov dword ptr [esp + 010h], edx
jmp short loc_72d130
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72d130:
mov edx, dword ptr [ecx*4 + ExtraBlocksY]
cmp esi, edx
lea ebx, [ecx*4 + ExtraBlocksY]
jne short loc_72d1a2
mov edx, dword ptr [esp + 028h]
cmp edx, dword ptr [ecx*4 + ExtraBlocksX]
lea edi, [ecx*4 + ExtraBlocksX]
jne short loc_72d1a2
cmp ecx, dword ptr [esp + 010h]
jge short loc_72d18e
mov eax, dword ptr [esp + 010h]
sub eax, ecx
lea edx, [ecx*4 + unk_c815ac]
lea esi, [ecx*4 + unk_c8159c]
shl eax, 2
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr ds:[NumExtraBlocks]
shr ecx, 2
mov esi, edx
mov edi, ebx
rep movsd
mov esi, dword ptr [esp + 038h]
loc_72d18e:
mov ecx, dword ptr [esp + 010h]
dec eax
dec ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr ds:[NumExtraBlocks], eax
mov ecx, 4
loc_72d1a2:
inc ecx
cmp ecx, eax
jl short loc_72d130
loc_72d1a7:
mov eax, dword ptr [esp + 0Ch]
inc esi
cmp esi, eax
mov dword ptr [esp + 038h], esi
jle near ptr loc_72d102
loc_72d1b8:
fld dword ptr [esp + 018h]
mov esi, dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 02Ch]
sub esp, 8
inc esi
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], esi
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + ebx*8 + 04Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 014h]
cmp esi, eax
fcomp dword ptr ds:[fZero]
jne near ptr loc_72d380
mov eax, dword ptr [esp + 034h]
cmp esi, eax
fnstsw ax
je near ptr loc_72d329
sub esp, 8
test ah, 5
jp short loc_72d222
fld dword ptr [esp + ebx*8 + 048h]
jmp short loc_72d22a
loc_72d222:
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
loc_72d22a:
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
mov edi, edi
loc_72d240:
mov edi, ebx
dec ebx
mov dword ptr [esp + 02Ch], ebx
jns short loc_72d252
mov eax, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 02Ch], eax
loc_72d252:
fld dword ptr [esp + edi*8 + 040h]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp + 038h]
mov ebx, dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 038h]
push ebx
push esi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 010h], eax
jle short loc_72d28e
push ebx
push esi
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
loc_72d28e:
mov ebx, dword ptr [esp + 02Ch]
fld dword ptr [esp + ebx*8 + 044h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 028h], eax
je short loc_72d240
fld dword ptr [esp + ebx*8 + 040h]
sub esp, 8
fsub dword ptr [esp + edi*8 + 048h]
fld dword ptr [esp + ebx*8 + 04Ch]
fsub dword ptr [esp + edi*8 + 04Ch]
lea edi, [esp + edi*8 + 04Ch]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi]
fstp qword ptr [esp]
call near ptr _ceil
fsub dword ptr [edi]
add esp, 8
fmul dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_72d3ac
fld dword ptr [esp + 01Ch]
fstp qword ptr [esp + 038h]
mov esi, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 010h], eax
jle near ptr loc_72d3ac
push esi
push edi
jmp short loc_72d39b
loc_72d329:
test ah, 5
jp short loc_72d376
mov edi, edi
loc_72d330:
fld dword ptr [esp + ebx*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
dec ebx
mov esi, eax
mov dword ptr [esp + 010h], esi
jns short loc_72d355
mov ebx, dword ptr [esp + 020h]
dec ebx
loc_72d355:
fld dword ptr [esp + ebx*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp esi, eax
jg short loc_72d330
mov dword ptr [esp + 02Ch], ebx
jmp short loc_72d3ac
loc_72d376:
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
jmp short loc_72d395
loc_72d380:
fnstsw ax
test ah, 5
jp short loc_72d38d
fld dword ptr [esp + 01Ch]
jmp short loc_72d395
loc_72d38d:
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
loc_72d395:
sub esp, 8
fstp qword ptr [esp]
loc_72d39b:
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
loc_72d3ac:
mov edi, dword ptr [esp + 030h]
fld dword ptr [esp + edi*8 + 044h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
cmp ecx, eax
jne near ptr loc_72d559
mov eax, dword ptr [esp + 034h]
cmp ecx, eax
fnstsw ax
je near ptr loc_72d50a
sub esp, 8
test ah, 1
jne short loc_72d3f9
fld dword ptr [esp + edi*8 + 048h]
jmp short loc_72d401
loc_72d3f9:
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 020h]
loc_72d401:
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, dword ptr [esp + 030h]
mov dword ptr [esp + 0Ch], eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72d420:
mov eax, dword ptr [esp + 020h]
mov edi, esi
inc esi
cmp esi, eax
mov dword ptr [esp + 030h], esi
jne short loc_72d437
mov dword ptr [esp + 030h], 0
loc_72d437:
fld dword ptr [esp + edi*8 + 040h]
fst dword ptr [esp + 024h]
fstp qword ptr [esp + 038h]
mov ebx, dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 038h]
push ebx
push esi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 0Ch], eax
jge short loc_72d473
push ebx
push esi
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
loc_72d473:
mov esi, dword ptr [esp + 030h]
fld dword ptr [esp + esi*8 + 044h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 028h], eax
je short loc_72d420
fld dword ptr [esp + esi*8 + 040h]
sub esp, 8
fsub dword ptr [esp + edi*8 + 048h]
fld dword ptr [esp + esi*8 + 04Ch]
fsub dword ptr [esp + edi*8 + 04Ch]
lea edi, [esp + edi*8 + 04Ch]
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [edi]
fstp qword ptr [esp]
call near ptr _ceil
fsub dword ptr [edi]
add esp, 8
fmul dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_72d585
fld dword ptr [esp + 024h]
fstp qword ptr [esp + 038h]
mov esi, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
push esi
push edi
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [esp + 0Ch], eax
jge short loc_72d585
push esi
push edi
jmp short loc_72d574
loc_72d50a:
test ah, 1
jne short loc_72d566
nop
loc_72d510:
fld dword ptr [esp + edi*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
mov eax, dword ptr [esp + 020h]
inc edi
cmp edi, eax
mov dword ptr [esp + 0Ch], esi
jne short loc_72d538
xor edi, edi
loc_72d538:
fld dword ptr [esp + edi*8 + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp esi, eax
jl short loc_72d510
mov dword ptr [esp + 030h], edi
jmp short loc_72d585
loc_72d559:
fnstsw ax
test ah, 1
jne short loc_72d566
fld dword ptr [esp + 024h]
jmp short loc_72d56e
loc_72d566:
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
loc_72d56e:
sub esp, 8
fstp qword ptr [esp]
loc_72d574:
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 0Ch], eax
loc_72d585:
mov eax, dword ptr [esp + 028h]
cmp eax, dword ptr [esp + 034h]
jle near ptr loc_72d0f0
loc_72d593:
mov eax, dword ptr ds:[NumExtraBlocks]
xor esi, esi
test eax, eax
jle short loc_72d5c0
mov edi, dword ptr [ebp + 010h]
loc_72d5a1:
mov ecx, dword ptr [esi*4 + ExtraBlocksX]
mov edx, dword ptr [esi*4 + ExtraBlocksY]
push ecx
push edx
call edi
mov eax, dword ptr ds:[NumExtraBlocks]
add esp, 8
inc esi
cmp esi, eax
jl short loc_72d5a1
loc_72d5c0:
mov dword ptr ds:[NumExtraBlocks], 0
loc_72d5ca:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
