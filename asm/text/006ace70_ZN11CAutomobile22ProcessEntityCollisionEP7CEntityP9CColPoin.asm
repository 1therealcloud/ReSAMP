.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_40fc80:near
extern sub_4185c0:near
extern sub_543490:near
extern unk_858c24:byte
extern unk_859f60:byte
extern unk_870fd0:byte
extern unk_8d31fc:byte
extern unk_8d3200:byte
extern unk_c1bff8:byte
extern unk_c1c0a8:byte
extern unk_c1c214:byte
public _ZN11CAutomobile22ProcessEntityCollisionEP7CEntityP9CColPoint
public loc_6ace8c
public loc_6acf93
public loc_6acfb8
public loc_6acfbc
public loc_6acfd9
public loc_6ad007
public loc_6ad02a
public loc_6ad069
public loc_6ad071
public loc_6ad083
public loc_6ad08f
public loc_6ad0a5
public loc_6ad0d0
public loc_6ad147
public loc_6ad161
public loc_6ad164
public loc_6ad1c7
public loc_6ad206
public loc_6ad25f
public loc_6ad263
public loc_6ad27c
public loc_6ad280
public loc_6ad299
public loc_6ad29d
public loc_6ad2b6
public loc_6ad2ba
public loc_6ad2d3
public loc_6ad2d7
public loc_6ad2f0
public loc_6ad2f4
public loc_6ad310
public loc_6ad317
public loc_6ad333
public loc_6ad33a
public loc_6ad378
public loc_6ad3d7
public loc_6ad3e3
public loc_6ad415
public loc_6ad41f
public loc_6ad42f
public loc_6ad433
public loc_6ad43f
public loc_6ad45a
public loc_6ad475
public loc_6ad47c
public loc_6ad4d0
public loc_6ad512
public loc_6ad5b8
public loc_6ad5e8
public loc_6ad600
public loc_6ad63f
public loc_6ad64a
public loc_6ad657
public loc_6ad672
public loc_6ad676
public loc_6ad680
public loc_6ad682
.text segment byte public use32 'CODE'
_ZN11CAutomobile22ProcessEntityCollisionEP7CEntityP9CColPoint:
sub esp, 088h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 010h
push edi
je short loc_6ace8c
or byte ptr [esi + 042Bh], 1
loc_6ace8c:
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ebx, dword ptr [eax + 02Ch]
movsx ecx, byte ptr [ebx + 6]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 07D4h]
mov dword ptr [esp + 094h], ecx
mov ecx, eax
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 07D8h]
mov dword ptr [esp + 058h], ecx
mov ecx, eax
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 07DCh]
mov dword ptr [esp + 05Ch], ecx
mov ecx, eax
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 07E0h]
mov dword ptr [esp + 060h], ecx
mov ecx, eax
mov dword ptr [esp + 034h], eax
mov ax, word ptr [esi + 022h]
xor edx, edx
cmp ax, 01B0h
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 064h], ecx
jne near ptr loc_6acf93
mov ecx, dword ptr [esi + 0618h]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esi + 061Ch]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esi + 0624h]
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esi + 0628h]
mov dword ptr [esp + 044h], ecx
mov ecx, dword ptr [esi + 0630h]
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [esi + 0634h]
mov dword ptr [esp + 04Ch], ecx
mov ecx, dword ptr [esi + 063Ch]
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [esi + 0640h]
mov dword ptr [esp + 054h], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 068h], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 06Ch], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 070h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 074h], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 078h], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 07Ch], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esp + 080h], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 084h], ecx
loc_6acf93:
mov ecx, dword ptr [esi + 040h]
test ch, 090h
mov edi, dword ptr [esp + 09Ch]
jne short loc_6acfb8
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
je short loc_6acfb8
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jne short loc_6acfbc
cmp cl, 2
jne short loc_6acfbc
loc_6acfb8:
mov byte ptr [ebx + 6], 0
loc_6acfbc:
mov eax, dword ptr [esi + 04C4h]
or ebp, 0FFFFFFFFh
cmp eax, edi
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 01Ch], ebp
je short loc_6acfd9
cmp dword ptr [esi + 04C8h], edi
jne short loc_6ad007
loc_6acfd9:
movsx eax, word ptr [ebx + 4]
mov ecx, edi
mov dword ptr [esp + 024h], eax
mov word ptr [ebx + 4], dx
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [eax + 02Ch]
movsx ebp, word ptr [ecx + 4]
mov ecx, edi
mov dword ptr [esp + 01Ch], ebp
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov word ptr [edx + 4], 0
loc_6ad007:
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 060h
je short loc_6ad069
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_6ad02a
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6ad02a:
mov eax, dword ptr [esp + 0A0h]
mov ebp, dword ptr [edi + 014h]
mov ebx, dword ptr [esi + 014h]
push 0
lea edx, [esp + 02Ch]
push edx
push offset unk_c1bff8
push eax
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 020h]
push eax
push ebp
push ecx
push ebx
call near ptr sub_4185c0
mov ebp, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 034h]
add esp, 020h
mov dword ptr [esp + 018h], eax
jmp short loc_6ad071
loc_6ad069:
mov dword ptr [esp + 018h], 0
loc_6ad071:
test ebp, ebp
jl short loc_6ad083
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov word ptr [edx + 4], bp
loc_6ad083:
mov eax, dword ptr [esp + 024h]
test eax, eax
jl short loc_6ad08f
mov word ptr [ebx + 4], ax
loc_6ad08f:
mov al, byte ptr [ebx + 6]
test al, al
jne short loc_6ad0a5
mov al, byte ptr [esp + 094h]
mov byte ptr [ebx + 6], al
jmp near ptr loc_6ad378
loc_6ad0a5:
lea ecx, [esi + 08F8h]
lea edx, [esi + 08E8h]
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 01Ch], offset unk_c1bff8
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 010h], edx
lea ebp, [esi + 072Ch]
nop
loc_6ad0d0:
mov ecx, dword ptr [esp + 014h]
fld dword ptr [esp + ecx*4 + 028h]
lea ecx, [esp + ecx*4 + 028h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6ad206
mov eax, dword ptr [esp + 010h]
fld dword ptr [ecx]
fcomp dword ptr [eax - 0114h]
fnstsw ax
test ah, 5
jp near ptr loc_6ad206
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx - 0114h], ecx
lea ebx, [ebp - 8]
push eax
mov ecx, ebx
call near ptr sub_40fc80
mov eax, dword ptr [esp + 020h]
mov cl, byte ptr [ebp + 01Dh]
mov edx, dword ptr [esp + 014h]
inc eax
mov dword ptr [esp + 020h], eax
mov byte ptr [edx + esi*1 + 0574h], cl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
je short loc_6ad147
cmp al, 4
jne near ptr loc_6ad1c7
loc_6ad147:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6ad161
add eax, 030h
jmp short loc_6ad164
loc_6ad161:
lea eax, [edi + 4]
loc_6ad164:
fld dword ptr [ebx]
fsub dword ptr [eax]
fstp dword ptr [esp + 088h]
mov ecx, dword ptr [esp + 088h]
fld dword ptr [ebp - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 08Ch]
fld dword ptr [ebp]
mov edx, dword ptr [esp + 08Ch]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 090h]
mov dword ptr [eax + 8], ecx
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 2
jne short loc_6ad1c7
mov eax, dword ptr [esp + 014h]
mov cl, byte ptr [eax + edi*1 + 0574h]
mov byte ptr [eax + esi*1 + 0574h], cl
loc_6ad1c7:
mov dl, byte ptr [ebp + 01Bh]
mov byte ptr [esi + 0BAh], dl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne short loc_6ad206
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], edi
xor ecx, dword ptr [edi + 01Ch]
and ecx, 040000000h
xor eax, ecx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi + 01Ch]
xor edx, eax
mov eax, dword ptr [edi + 01Ch]
and edx, 07FFFFFFFh
xor edx, eax
mov dword ptr [esi + 01Ch], edx
loc_6ad206:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
add eax, 0Ch
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 01Ch]
add eax, 02Ch
inc edx
add ecx, 4
add ebp, 02Ch
cmp eax, offset unk_c1c0a8
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 01Ch], eax
jl near ptr loc_6ad0d0
cmp word ptr [esi + 022h], 01B0h
jne near ptr loc_6ad378
fld dword ptr [esp + 038h]
fcomp dword ptr [esp + 068h]
fnstsw ax
test ah, 5
jp short loc_6ad25f
fld dword ptr [esp + 038h]
jmp short loc_6ad263
loc_6ad25f:
fld dword ptr [esp + 068h]
loc_6ad263:
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fcomp dword ptr [esp + 06Ch]
fnstsw ax
test ah, 5
jp short loc_6ad27c
fld dword ptr [esp + 03Ch]
jmp short loc_6ad280
loc_6ad27c:
fld dword ptr [esp + 06Ch]
loc_6ad280:
fst dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 5
jp short loc_6ad299
fld dword ptr [esp + 040h]
jmp short loc_6ad29d
loc_6ad299:
fld dword ptr [esp + 070h]
loc_6ad29d:
fst dword ptr [esp + 040h]
fld dword ptr [esp + 044h]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_6ad2b6
fld dword ptr [esp + 044h]
jmp short loc_6ad2ba
loc_6ad2b6:
fld dword ptr [esp + 074h]
loc_6ad2ba:
fst dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
fcomp dword ptr [esp + 078h]
fnstsw ax
test ah, 5
jp short loc_6ad2d3
fld dword ptr [esp + 048h]
jmp short loc_6ad2d7
loc_6ad2d3:
fld dword ptr [esp + 078h]
loc_6ad2d7:
fst dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fcomp dword ptr [esp + 07Ch]
fnstsw ax
test ah, 5
jp short loc_6ad2f0
fld dword ptr [esp + 04Ch]
jmp short loc_6ad2f4
loc_6ad2f0:
fld dword ptr [esp + 07Ch]
loc_6ad2f4:
fst dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp short loc_6ad310
fld dword ptr [esp + 050h]
jmp short loc_6ad317
loc_6ad310:
fld dword ptr [esp + 080h]
loc_6ad317:
fst dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 084h]
fnstsw ax
test ah, 5
jp short loc_6ad333
fld dword ptr [esp + 054h]
jmp short loc_6ad33a
loc_6ad333:
fld dword ptr [esp + 084h]
loc_6ad33a:
mov eax, dword ptr [esp + 038h]
fst dword ptr [esp + 054h]
fxch st(6)
mov dword ptr [esi + 0618h], eax
fstp dword ptr [esi + 061Ch]
fxch st(4)
fstp dword ptr [esi + 0624h]
fxch st(2)
fstp dword ptr [esi + 0628h]
fstp dword ptr [esi + 0630h]
fstp dword ptr [esi + 0634h]
fstp dword ptr [esi + 063Ch]
fstp dword ptr [esi + 0640h]
loc_6ad378:
cmp word ptr [esi + 022h], 0212h
mov eax, dword ptr [esp + 018h]
jne near ptr loc_6ad42f
test eax, eax
jle near ptr loc_6ad433
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 4
jne near ptr loc_6ad42f
cmp word ptr [esi + 086Ch], 0
jne near ptr loc_6ad42f
cmp word ptr [esi + 086Eh], 0
jne near ptr loc_6ad42f
xor edx, edx
test eax, eax
mov dword ptr [esp + 010h], edx
jle short loc_6ad433
mov ecx, dword ptr [esp + 0A0h]
lea ebp, [eax - 1]
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 014h], ecx
loc_6ad3d7:
cmp byte ptr [ecx + 020h], 041h
jne short loc_6ad41f
cmp edx, ebp
jge short loc_6ad415
sub ebp, edx
loc_6ad3e3:
lea ebx, [ecx + 02Ch]
push ebx
call near ptr sub_40fc80
dec ebp
mov ecx, ebx
jne short loc_6ad3e3
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 01Ch]
dec ecx
sub eax, 02Ch
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
loc_6ad415:
dec eax
dec ebp
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], ebp
loc_6ad41f:
inc edx
add ecx, 02Ch
cmp edx, eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], ecx
jl short loc_6ad3d7
loc_6ad42f:
test eax, eax
jg short loc_6ad43f
loc_6ad433:
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
jle near ptr loc_6ad682
loc_6ad43f:
push edi
mov ecx, esi
call near ptr sub_543490
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 1
je short loc_6ad45a
push esi
mov ecx, edi
call near ptr sub_543490
loc_6ad45a:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
jle short loc_6ad47c
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
je short loc_6ad475
cmp al, 4
jne short loc_6ad47c
test byte ptr [edi + 040h], 4
je short loc_6ad47c
loc_6ad475:
or dword ptr [esi + 01Ch], 01000h
loc_6ad47c:
mov eax, dword ptr [esp + 020h]
test eax, eax
jle near ptr loc_6ad680
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne near ptr loc_6ad680
mov edx, dword ptr [esi + 0384h]
fld dword ptr [edx + 0B4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
mov eax, ecx
jne near ptr loc_6ad682
mov edx, dword ptr [esp + 0A0h]
xor edi, edi
imul eax, eax, 02Ch
lea ebp, [eax + edx*1 + 021h]
jmp short loc_6ad4d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6ad4d0:
fld dword ptr [esi + edi*4 + 0878h]
fdiv dword ptr [esi + edi*4 + 0888h]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esi + edi*4 + 07E4h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + edi*4 + 058h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6ad512
mov eax, dword ptr [esp + edi*4 + 058h]
mov dword ptr [esp + 020h], eax
loc_6ad512:
fld dword ptr [esp + 020h]
fsub dword ptr [esi + edi*4 + 07D4h]
fmul dword ptr [esi + edi*4 + 0888h]
fcomp dword ptr ds:[unk_8d3200]
fnstsw ax
test ah, 041h
jne near ptr loc_6ad676
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
test eax, eax
jne near ptr loc_6ad672
mov ecx, edi
imul ecx, ecx, 02Ch
movzx edx, byte ptr [ecx + esi*1 + 0747h]
lea ebx, [ecx + esi*1]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
je near ptr loc_6ad672
cmp byte ptr [ebx + 0747h], 0B2h
je near ptr loc_6ad672
add ebx, 0724h
push ebx
lea ecx, [ebp - 021h]
call near ptr sub_40fc80
fld dword ptr [esp + 020h]
fsub dword ptr [esi + edi*4 + 07D4h]
fmul dword ptr [esi + edi*4 + 0888h]
fsub dword ptr ds:[unk_c1c214]
fld dword ptr ds:[unk_8d31fc]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ad5b8
fstp st(0)
fld dword ptr ds:[unk_8d31fc]
loc_6ad5b8:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fabs
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_6ad5e8
fld dword ptr ds:[unk_858c24]
jmp short loc_6ad600
loc_6ad5e8:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fabs
loc_6ad600:
test edi, edi
fld dword ptr [ebp - 9]
fmul dword ptr [ecx + 028h]
mov eax, dword ptr [esi + 0384h]
fld dword ptr [ebp - 011h]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [ecx + 024h]
fmul dword ptr [ebp - 0Dh]
faddp st(1), st(0)
fabs
fmul st(0), st(1)
fmul st(0), st(2)
fmul dword ptr ds:[unk_859f60]
fmul dword ptr [eax + 0B4h]
fstp dword ptr [ebp + 7]
fstp st(0)
fstp st(0)
jne short loc_6ad63f
mov byte ptr [ebp], 0Dh
jmp short loc_6ad657
loc_6ad63f:
cmp edi, 1
jne short loc_6ad64a
mov byte ptr [ebp], 0Fh
jmp short loc_6ad657
loc_6ad64a:
cmp edi, 2
setne cl
lea ecx, [ecx + ecx*1 + 0Eh]
mov byte ptr [ebp], cl
loc_6ad657:
mov eax, dword ptr [esp + 018h]
cmp eax, 01Fh
mov byte ptr [ebp - 1], 03Ch
mov byte ptr [ebp + 2], 03Ch
jge short loc_6ad672
mov ecx, eax
inc ecx
mov dword ptr [esp + 018h], ecx
add ebp, 02Ch
loc_6ad672:
mov ecx, dword ptr [esp + 018h]
loc_6ad676:
inc edi
cmp edi, 4
jl near ptr loc_6ad4d0
loc_6ad680:
mov eax, ecx
loc_6ad682:
pop edi
pop esi
pop ebp
pop ebx
add esp, 088h
ret 8
db 090h
.text ends
end
