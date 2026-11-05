.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane:near
extern _ZN10CCollision23CalculateTrianglePlanesEP9CColModel:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern dummy_404350:near
extern sub_411590:near
extern sub_506ee0:near
extern sub_71b620:near
extern unk_c72fa8:byte
extern vector_constructor_403D60:near
public sub_71cf50
public loc_71cf84
public loc_71cfb4
public loc_71cfc0
public loc_71d024
public loc_71d064
public loc_71d0f0
public loc_71d11a
public loc_71d1b2
public loc_71d1ba
public loc_71d1cf
public loc_71d1d3
public loc_71d1e4
public loc_71d201
public loc_71d209
public loc_71d21e
public loc_71d222
public loc_71d233
public loc_71d23d
public loc_71d270
public loc_71d2a0
public loc_71d2a2
public loc_71d32d
public loc_71d330
public loc_71d4a6
public loc_71d4b2
public loc_71d4b5
public loc_71d4c9
public loc_71d4cd
public loc_71d4d5
.text segment byte public use32 'CODE'
sub_71cf50:
sub esp, 0BCh
mov eax, dword ptr ds:[unk_c72fa8]
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
mov ebx, dword ptr [edx + 8]
push ebp
push esi
lea esi, [eax + 03E8h]
cmp ecx, esi
push edi
mov dword ptr [esp + 078h], edx
jae short loc_71cf84
cmp ecx, eax
jae near ptr loc_71d4d5
loc_71cf84:
test ebx, ebx
mov eax, dword ptr [esp + 0DCh]
mov dword ptr [esp + 0A0h], eax
mov byte ptr [esp + 0A5h], 0
mov byte ptr [esp + 0A4h], 0
je near ptr loc_71d4d5
mov eax, ebx
imul eax, eax, 019Ch
jmp short loc_71cfc0
loc_71cfb4:
mov eax, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 078h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_71cfc0:
mov ecx, dword ptr [edx + 4]
dec ebx
sub eax, 019Ch
test byte ptr [ebx + ecx*1], 080h
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 068h], eax
jne near ptr loc_71d4cd
mov esi, dword ptr [edx]
add esi, eax
je near ptr loc_71d4cd
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne near ptr loc_71d4cd
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
je near ptr loc_71d4cd
mov ax, word ptr [eax + 012h]
and ax, 07800h
cmp ax, 02000h
je short loc_71d024
cmp ax, 02800h
jne near ptr loc_71d4cd
loc_71d024:
test byte ptr [esi + 01Ch], 1
je near ptr loc_71d4cd
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov edi, dword ptr [edx + 02Ch]
test edi, edi
je near ptr loc_71d4cd
cmp word ptr [edi + 4], 2
jl near ptr loc_71d4cd
mov eax, dword ptr [esi + 014h]
test eax, eax
mov byte ptr [esp + 013h], 0
lea ecx, [eax + 030h]
jne short loc_71d064
lea ecx, [esi + 4]
loc_71d064:
fld dword ptr [esp + 0D0h]
push edx
fsub dword ptr [ecx]
fld dword ptr [esp + 0D8h]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 0DCh]
fsub dword ptr [ecx + 8]
fld st(0)
fmul dword ptr [eax + 8]
fld st(2)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 098h]
mov eax, dword ptr [esi + 014h]
fld st(0)
add eax, 010h
fmul dword ptr [eax + 8]
fld st(2)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 09Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax + 028h]
add eax, 020h
fxch st(1)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 0A0h]
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP9CColModel
xor ebp, ebp
add esp, 4
cmp word ptr [edi + 4], bp
jle near ptr loc_71d4cd
xor ebx, ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_71d0f0:
mov edx, dword ptr [edi + 01Ch]
mov eax, dword ptr [edi + 018h]
add edx, ebx
push edx
mov edx, dword ptr [edi + 014h]
lea ecx, [eax + ebp*8]
push ecx
push edx
lea eax, [esp + 0A0h]
push eax
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
je short loc_71d11a
mov byte ptr [esp + 013h], 1
loc_71d11a:
movsx ecx, word ptr [edi + 4]
inc ebp
add ebx, 0Ah
cmp ebp, ecx
jl short loc_71d0f0
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_71d4c9
test byte ptr [esi + 0140h], 010h
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_c72fa8], edx
je near ptr loc_71d4a6
push offset dummy_404350
push 4
push 0Ch
lea eax, [esp + 038h]
push eax
call near ptr vector_constructor_403D60
mov edi, dword ptr [edi + 014h]
lea ecx, [esp + 02Ch]
push edi
push ecx
call near ptr sub_411590
lea edx, [edi + 6]
push edx
lea eax, [esp + 044h]
push eax
call near ptr sub_411590
lea ecx, [edi + 0Ch]
push ecx
lea edx, [esp + 058h]
push edx
call near ptr sub_411590
add edi, 012h
lea eax, [esp + 068h]
push edi
push eax
call near ptr sub_411590
fld dword ptr [esp + 06Ch]
fcomp dword ptr [esp + 078h]
add esp, 020h
fnstsw ax
test ah, 5
jp short loc_71d1b2
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 01Ch], ecx
jmp short loc_71d1ba
loc_71d1b2:
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 01Ch], edx
loc_71d1ba:
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp short loc_71d1cf
fld dword ptr [esp + 034h]
jmp short loc_71d1d3
loc_71d1cf:
fld dword ptr [esp + 040h]
loc_71d1d3:
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_71d1e4
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_71d1e4:
fst dword ptr [esp + 018h]
fld dword ptr [esp + 04Ch]
fcomp dword ptr [esp + 058h]
fnstsw ax
test ah, 041h
jne short loc_71d201
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 020h], eax
jmp short loc_71d209
loc_71d201:
mov ecx, dword ptr [esp + 058h]
mov dword ptr [esp + 020h], ecx
loc_71d209:
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jne short loc_71d21e
fld dword ptr [esp + 034h]
jmp short loc_71d222
loc_71d21e:
fld dword ptr [esp + 040h]
loc_71d222:
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_71d233
fstp dword ptr [esp + 028h]
jmp short loc_71d23d
loc_71d233:
mov edx, dword ptr [esp + 020h]
fstp st(0)
mov dword ptr [esp + 028h], edx
loc_71d23d:
fld dword ptr [esp + 038h]
mov edi, 1
fsub dword ptr [esp + 02Ch]
mov ecx, 2
fld dword ptr [esp + 03Ch]
lea edx, [esp + 044h]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 024h]
nop
loc_71d270:
fld dword ptr [edx]
fsub dword ptr [esp + 02Ch]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_71d2a0
fstp dword ptr [esp + 024h]
mov edi, ecx
jmp short loc_71d2a2
loc_71d2a0:
fstp st(0)
loc_71d2a2:
inc ecx
add edx, 0Ch
cmp ecx, 3
jle short loc_71d270
mov eax, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 0B0h]
mov ecx, dword ptr [esp + 030h]
lea edx, [esp + 0A8h]
mov dword ptr [esp + 0A8h], eax
mov eax, dword ptr [esi + 014h]
push edx
mov dword ptr [esp + 0B0h], ecx
push eax
lea ecx, [esp + 064h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 014h]
lea eax, [edi + edi*2]
shl eax, 2
fld dword ptr [esp + eax*1 + 038h]
mov dword ptr [esp + 0C8h], edx
fstp dword ptr [esp + 0C0h]
lea edx, [esp + 0CCh]
fld dword ptr [esp + eax*1 + 03Ch]
lea eax, [esp + 0C0h]
push eax
push ecx
fstp dword ptr [esp + 0CCh]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esi + 014h]
add esp, 018h
test eax, eax
je short loc_71d32d
add eax, 030h
jmp short loc_71d330
loc_71d32d:
lea eax, [esi + 4]
loc_71d330:
push eax
push 07Eh
mov ecx, offset AudioEngine
call near ptr sub_506ee0
fld dword ptr [esp + 0C0h]
fsub dword ptr [esp + 05Ch]
mov eax, dword ptr [esi + 0140h]
mov edx, dword ptr [esp + 0D0h]
push 0
shr eax, 4
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 0C8h]
and eax, 0FFFFFF01h
fsub dword ptr [esp + 064h]
push 1
push 0
push eax
mov eax, dword ptr [esp + 0E4h]
push 03DCCCCCDh
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0F8h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 0A8h], 0
mov ecx, dword ptr [esp + 0A8h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 0ACh], 0
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 0B8h]
fld dword ptr [esp + 0F4h]
sub esp, 0Ch
fsub dword ptr [esp + 09Ch]
mov dword ptr [esp + 0BCh], 0
mov ecx, dword ptr [esp + 0BCh]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 0C0h]
mov ecx, dword ptr [esp + 0C4h]
mov edx, esp
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 0C8h]
mov eax, dword ptr [esp + 0C8h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 050h]
mov dword ptr [edx + 8], eax
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 0B0h], 0
fstp dword ptr [esp + 0B8h]
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0B8h]
mov dword ptr [esp + 0B4h], 0
mov eax, dword ptr [esp + 0B4h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 0A4h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0B4h]
mov dword ptr [eax + 4], edx
push 1
mov dword ptr [eax + 8], ecx
call near ptr sub_71b620
mov ecx, dword ptr [esi + 0140h]
mov eax, dword ptr [esi + 01Ch]
or ecx, 020h
add esp, 054h
and eax, 0FFFFFF7Eh
mov dword ptr [esi + 0140h], ecx
mov dword ptr [esi + 01Ch], eax
jmp short loc_71d4c9
loc_71d4a6:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_71d4b2
add eax, 030h
jmp short loc_71d4b5
loc_71d4b2:
lea eax, [esi + 4]
loc_71d4b5:
push eax
push 07Bh
mov ecx, offset AudioEngine
call near ptr sub_506ee0
or dword ptr [esi + 0140h], 010h
loc_71d4c9:
mov ebx, dword ptr [esp + 014h]
loc_71d4cd:
test ebx, ebx
jne near ptr loc_71cfb4
loc_71d4d5:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0BCh
ret
.text ends
end
