.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimKeyFrameApply:near
extern _RwEngineInstance:byte
extern _RwFrameDirty:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern fOne:byte
public _RpHAnimHierarchyUpdateMatrices
public loc_7c5229
public loc_7c522d
public loc_7c52b1
public loc_7c52f2
public loc_7c530e
public loc_7c534b
public loc_7c53e7
public loc_7c53ef
public loc_7c551c
public loc_7c5527
public loc_7c5579
public loc_7c557d
public loc_7c559a
public loc_7c55cb
public loc_7c55d2
public loc_7c55e0
public loc_7c5615
public loc_7c5622
public loc_7c565b
public loc_7c570a
public loc_7c5715
public loc_7c5718
public loc_7c5755
public loc_7c5759
public loc_7c57db
public loc_7c582a
public loc_7c5846
public loc_7c5883
public loc_7c591c
public loc_7c5920
public loc_7c5a4d
public loc_7c5a58
public loc_7c5aa8
public loc_7c5ab2
public loc_7c5aba
public loc_7c5ad6
public loc_7c5ae8
public loc_7c5af4
public loc_7c5b19
public loc_7c5b1d
public loc_7c5b50
public loc_7c5b60
.text segment byte public use32 'CODE'
_RpHAnimHierarchyUpdateMatrices:
sub esp, 0A14h
push ebx
push ebp
mov ebp, dword ptr [esp + 0A20h]
push esi
push edi
mov edx, dword ptr [ebp]
test dl, 2
mov dword ptr [esp + 01Ch], edx
je near ptr loc_7c5622
mov eax, dword ptr [ebp + 014h]
mov ebx, dword ptr [eax + 4]
test ebx, ebx
je near ptr loc_7c534b
push ebx
call near ptr _RwFrameDirty
add esp, 4
test eax, eax
jne near ptr loc_7c52f2
push ebx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, 010h
mov esi, eax
lea edi, [esp + 0A8h]
add esp, 4
rep movsd
loc_7c5229:
mov edx, dword ptr [esp + 01Ch]
loc_7c522d:
mov esi, edx
and esi, 02000h
mov dword ptr [esp + 028h], esi
je short loc_7c52b1
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx + 0A0h]
test byte ptr [eax + 3], 3
jne short loc_7c52b1
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + 0BCh]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 0A0h]
add edx, 0BCh
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [ebp + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx + 0A0h]
mov edx, dword ptr [ecx + 0BCh]
add eax, 8
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 0A0h]
add ecx, 8
mov dword ptr [edx + 0BCh], ecx
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax + 0A0h]
or byte ptr [eax + 3], 2
loc_7c52b1:
mov eax, dword ptr [ebp + 020h]
mov dword ptr [esp + 024h], 0
mov ecx, dword ptr [eax + 024h]
mov edx, dword ptr [eax + 03Ch]
mov dword ptr [esp + 044h], ecx
lea ebx, [eax + 04Ch]
mov eax, dword ptr [ebp + 4]
lea ecx, [esp + 0264h]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [esp + 04Ch], edx
jle near ptr loc_7c5b50
add ecx, 8
mov dword ptr [esp + 018h], ecx
jmp near ptr loc_7c53ef
loc_7c52f2:
lea esi, [ebx + 010h]
mov ecx, 010h
lea edi, [esp + 0A4h]
rep movsd
mov ebx, dword ptr [ebx + 4]
test ebx, ebx
je near ptr loc_7c5229
loc_7c530e:
mov ecx, 010h
lea esi, [esp + 0A4h]
lea edi, [esp + 01A4h]
lea edx, [esp + 01A4h]
rep movsd
lea ecx, [ebx + 010h]
lea eax, [esp + 0A4h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ebx, dword ptr [ebx + 4]
add esp, 0Ch
test ebx, ebx
jne short loc_7c530e
jmp near ptr loc_7c5229
loc_7c534b:
mov eax, dword ptr [esp + 0B0h]
mov dword ptr [esp + 0CCh], 03F800000h
or eax, 020003h
mov dword ptr [esp + 0B8h], 03F800000h
mov dword ptr [esp + 0A4h], 03F800000h
mov dword ptr [esp + 0B4h], 0
mov dword ptr [esp + 0ACh], 0
mov dword ptr [esp + 0A8h], 0
mov dword ptr [esp + 0C8h], 0
mov dword ptr [esp + 0C4h], 0
mov dword ptr [esp + 0BCh], 0
mov dword ptr [esp + 0DCh], 0
mov dword ptr [esp + 0D8h], 0
mov dword ptr [esp + 0D4h], 0
mov dword ptr [esp + 0B0h], eax
jmp near ptr loc_7c522d
loc_7c53e7:
mov esi, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 04Ch]
loc_7c53ef:
cmp edx, offset _RpHAnimKeyFrameApply
jne near ptr loc_7c551c
fld dword ptr [ebx + 8]
fld dword ptr [ebx + 0Ch]
fld st(1)
fmul st(0), st(2)
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [ebx + 014h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 020h], eax
fstp dword ptr [esp + 038h]
fld st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
fmul st(0), st(2)
fstp dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
fmul st(0), st(2)
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 03Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 034h]
fadd st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 030h]
fsub st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 034h]
fsub st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 064h]
fstp st(0)
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 038h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 098h]
fadd dword ptr [esp + 02Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 06Ch]
fadd dword ptr [esp + 030h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 098h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 038h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebx + 01Ch]
mov eax, dword ptr [ebx + 020h]
mov dword ptr [esp + 060h], 3
fstp dword ptr [esp + 07Ch]
mov dword ptr [esp + 084h], ecx
mov dword ptr [esp + 088h], edx
mov dword ptr [esp + 08Ch], eax
jmp short loc_7c5527
loc_7c551c:
lea ecx, [esp + 054h]
push ebx
push ecx
call edx
add esp, 8
loc_7c5527:
lea edx, [esp + 0A4h]
lea eax, [esp + 054h]
push edx
lea ecx, [esp + 0168h]
push eax
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov edx, dword ptr [esp + 024h]
add esp, 0Ch
mov eax, dword ptr [edx + 4]
test eax, eax
je short loc_7c559a
mov ecx, dword ptr [esp + 01Ch]
test ch, 010h
je short loc_7c5579
lea edi, [eax + 010h]
mov ecx, 010h
lea esi, [esp + 054h]
rep movsd
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
jne short loc_7c557d
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
jmp short loc_7c559a
loc_7c5579:
test esi, esi
je short loc_7c559a
loc_7c557d:
lea edi, [eax + 050h]
mov ecx, 010h
lea esi, [esp + 0164h]
rep movsd
mov cl, byte ptr [eax + 3]
and cl, 0FBh
or cl, 8
mov byte ptr [eax + 3], cl
loc_7c559a:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx]
and eax, 3
sub eax, 0
je short loc_7c55cb
dec eax
je short loc_7c5615
dec eax
jne short loc_7c55e0
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
mov ecx, 010h
lea esi, [esp + 0A4h]
add eax, 040h
rep movsd
mov dword ptr [esp + 014h], eax
loc_7c55cb:
lea esi, [esp + 0164h]
loc_7c55d2:
lea edi, [esp + 0A4h]
mov ecx, 010h
rep movsd
loc_7c55e0:
mov edi, dword ptr [esp + 044h]
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [ebp + 4]
add ebx, edi
add esi, 010h
inc eax
mov dword ptr [esp + 018h], esi
cmp eax, ecx
mov dword ptr [esp + 024h], eax
jl near ptr loc_7c53e7
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0A14h
ret
loc_7c5615:
mov esi, dword ptr [esp + 014h]
sub esi, 040h
mov dword ptr [esp + 014h], esi
jmp short loc_7c55d2
loc_7c5622:
test dl, 1
mov esi, 020003h
je short loc_7c565b
mov eax, dword ptr [ebp + 01Ch]
cmp eax, -1
je short loc_7c565b
mov ecx, dword ptr [ebp + 018h]
shl eax, 6
add eax, dword ptr [ecx + 8]
test dh, 020h
mov dword ptr [esp + 010h], eax
je near ptr loc_7c5759
test dh, 040h
je near ptr loc_7c5759
mov ecx, dword ptr [ecx + 014h]
jmp near ptr loc_7c5718
loc_7c565b:
test dh, 040h
je near ptr loc_7c570a
mov ecx, dword ptr [esp + 0130h]
lea eax, [esp + 0124h]
or ecx, esi
mov dword ptr [esp + 014Ch], 03F800000h
test dh, 020h
mov dword ptr [esp + 0138h], 03F800000h
mov dword ptr [esp + 0124h], 03F800000h
mov dword ptr [esp + 0134h], 0
mov dword ptr [esp + 012Ch], 0
mov dword ptr [esp + 0128h], 0
mov dword ptr [esp + 0148h], 0
mov dword ptr [esp + 0144h], 0
mov dword ptr [esp + 013Ch], 0
mov dword ptr [esp + 015Ch], 0
mov dword ptr [esp + 0158h], 0
mov dword ptr [esp + 0154h], 0
mov dword ptr [esp + 0130h], ecx
mov dword ptr [esp + 010h], eax
je short loc_7c5759
jmp short loc_7c5715
loc_7c570a:
lea eax, [esp + 0E4h]
mov dword ptr [esp + 010h], eax
loc_7c5715:
mov ecx, dword ptr [ebp + 014h]
loc_7c5718:
test ecx, ecx
je near ptr loc_7c5883
mov ebx, dword ptr [ecx + 4]
test ebx, ebx
je near ptr loc_7c5883
push ebx
call near ptr _RwFrameDirty
add esp, 4
test eax, eax
jne near ptr loc_7c582a
push ebx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, 010h
mov esi, eax
lea edi, [esp + 0E8h]
add esp, 4
rep movsd
loc_7c5755:
mov edx, dword ptr [esp + 01Ch]
loc_7c5759:
and edx, 02000h
mov dword ptr [esp + 044h], edx
je short loc_7c57db
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx + 0A0h]
test byte ptr [eax + 3], 3
jne short loc_7c57db
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + 0BCh]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 0A0h]
add edx, 0BCh
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [ebp + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx + 0A0h]
mov edx, dword ptr [ecx + 0BCh]
add eax, 8
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 0A0h]
add ecx, 8
mov dword ptr [edx + 0BCh], ecx
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax + 0A0h]
or byte ptr [eax + 3], 2
loc_7c57db:
mov eax, dword ptr [ebp + 020h]
mov esi, dword ptr [ebp + 8]
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 04Ch], 0
mov edx, dword ptr [eax + 024h]
mov ecx, dword ptr [eax + 03Ch]
mov dword ptr [esp + 094h], edx
lea edi, [eax + 04Ch]
mov eax, dword ptr [ebp + 4]
lea edx, [esp + 01A8h]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 048h], edi
jle near ptr loc_7c5b50
add edx, 8
mov dword ptr [esp + 020h], edx
jmp near ptr loc_7c5920
loc_7c582a:
lea esi, [ebx + 010h]
mov ecx, 010h
lea edi, [esp + 0E4h]
rep movsd
mov ebx, dword ptr [ebx + 4]
test ebx, ebx
je near ptr loc_7c5755
loc_7c5846:
mov ecx, 010h
lea esi, [esp + 0E4h]
lea edi, [esp + 01A4h]
lea edx, [esp + 01A4h]
rep movsd
lea ecx, [ebx + 010h]
lea eax, [esp + 0E4h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ebx, dword ptr [ebx + 4]
add esp, 0Ch
test ebx, ebx
jne short loc_7c5846
jmp near ptr loc_7c5755
loc_7c5883:
mov eax, dword ptr [esp + 0F0h]
mov dword ptr [esp + 010Ch], 03F800000h
or eax, esi
mov dword ptr [esp + 0F8h], 03F800000h
mov dword ptr [esp + 0E4h], 03F800000h
mov dword ptr [esp + 0F4h], 0
mov dword ptr [esp + 0ECh], 0
mov dword ptr [esp + 0E8h], 0
mov dword ptr [esp + 0108h], 0
mov dword ptr [esp + 0104h], 0
mov dword ptr [esp + 0FCh], 0
mov dword ptr [esp + 011Ch], 0
mov dword ptr [esp + 0118h], 0
mov dword ptr [esp + 0114h], 0
mov dword ptr [esp + 0F0h], eax
jmp near ptr loc_7c5759
loc_7c591c:
mov ecx, dword ptr [esp + 050h]
loc_7c5920:
cmp ecx, offset _RpHAnimKeyFrameApply
jne near ptr loc_7c5a4d
fld dword ptr [edi + 8]
fld dword ptr [edi + 0Ch]
fld st(1)
fmul st(0), st(2)
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fstp dword ptr [esp + 03Ch]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 028h]
fmul st(0), st(2)
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 030h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 040h]
fadd st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 03Ch]
fsub st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 040h]
fsub st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 064h]
fstp st(0)
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 02Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 098h]
fadd dword ptr [esp + 038h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 06Ch]
fadd dword ptr [esp + 03Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 098h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 02Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
mov edx, dword ptr [edi + 018h]
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 020h]
mov dword ptr [esp + 060h], 3
fstp dword ptr [esp + 07Ch]
mov dword ptr [esp + 084h], edx
mov dword ptr [esp + 088h], eax
mov dword ptr [esp + 08Ch], ecx
jmp short loc_7c5a58
loc_7c5a4d:
lea edx, [esp + 054h]
push edi
push edx
call ecx
add esp, 8
loc_7c5a58:
mov eax, dword ptr [esp + 010h]
lea ecx, [esp + 054h]
push eax
push ecx
push esi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov edx, dword ptr [esp + 02Ch]
add esp, 0Ch
mov ebx, dword ptr [edx + 4]
test ebx, ebx
je short loc_7c5af4
mov eax, dword ptr [esp + 01Ch]
test ah, 010h
je short loc_7c5aa8
lea edi, [ebx + 010h]
mov ecx, 010h
lea esi, [esp + 054h]
rep movsd
mov ecx, dword ptr [esp + 044h]
test ecx, ecx
jne short loc_7c5ab2
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov edi, dword ptr [esp + 04Ch]
mov esi, dword ptr [esp + 028h]
add esp, 4
jmp short loc_7c5af4
loc_7c5aa8:
mov ecx, dword ptr [esp + 044h]
test ecx, ecx
je short loc_7c5af4
jmp short loc_7c5aba
loc_7c5ab2:
mov edi, dword ptr [esp + 048h]
mov esi, dword ptr [esp + 024h]
loc_7c5aba:
test ah, 040h
je short loc_7c5ad6
lea eax, [esp + 0E4h]
lea ecx, [ebx + 050h]
push eax
push esi
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
jmp short loc_7c5ae8
loc_7c5ad6:
lea edi, [ebx + 050h]
mov ecx, 010h
rep movsd
mov edi, dword ptr [esp + 048h]
mov esi, dword ptr [esp + 024h]
loc_7c5ae8:
mov dl, byte ptr [ebx + 3]
and dl, 0FBh
or dl, 8
mov byte ptr [ebx + 3], dl
loc_7c5af4:
mov eax, dword ptr [esp + 020h]
mov eax, dword ptr [eax]
and eax, 3
sub eax, 0
je short loc_7c5b19
dec eax
je short loc_7c5b60
dec eax
jne short loc_7c5b1d
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
add eax, 4
mov dword ptr [esp + 018h], eax
loc_7c5b19:
mov dword ptr [esp + 010h], esi
loc_7c5b1d:
mov ecx, dword ptr [esp + 094h]
mov ebx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 04Ch]
add edi, ecx
mov ecx, dword ptr [ebp + 4]
add esi, 040h
add ebx, 010h
inc eax
cmp eax, ecx
mov dword ptr [esp + 048h], edi
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 04Ch], eax
jl near ptr loc_7c591c
loc_7c5b50:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0A14h
ret
loc_7c5b60:
mov eax, dword ptr [esp + 018h]
sub eax, 4
mov dword ptr [esp + 018h], eax
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
jmp short loc_7c5b1d
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
