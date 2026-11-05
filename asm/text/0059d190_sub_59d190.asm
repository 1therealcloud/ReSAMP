.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:near
extern unk_858b8c:byte
extern unk_866e60:byte
public sub_59d190
public loc_59d1e0
public loc_59d1f5
public loc_59d20a
public loc_59d21f
public loc_59d234
public loc_59d247
public loc_59d254
public loc_59d269
public loc_59d27e
public loc_59d293
public loc_59d2a8
public loc_59d2bd
public loc_59d2cc
public loc_59d2e1
public loc_59d2f6
public loc_59d30b
public loc_59d320
public loc_59d335
public loc_59d344
public loc_59d34e
public loc_59d390
public loc_59d436
public loc_59d502
public loc_59d52d
public loc_59d55c
.text segment byte public use32 'CODE'
sub_59d190:
sub esp, 034h
fld dword ptr ds:[unk_866e60]
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
movzx edi, word ptr [esi + 04Eh]
test edi, edi
mov dword ptr [esp + 014h], 04B18967Fh
mov dword ptr [esp + 010h], 04B18967Fh
mov dword ptr [esp + 0Ch], 04B18967Fh
mov dword ptr [esp + 01Ch], 0CB18967Fh
mov dword ptr [esp + 018h], 0CB18967Fh
jle near ptr loc_59d34e
mov ecx, dword ptr [esi + 050h]
movzx edx, word ptr [esi + 04Eh]
add ecx, 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_59d1e0:
fld dword ptr [ecx - 8]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_59d1f5
mov eax, dword ptr [ecx - 8]
mov dword ptr [esp + 0Ch], eax
loc_59d1f5:
fld dword ptr [ecx - 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_59d20a
mov eax, dword ptr [ecx - 8]
mov dword ptr [esp + 018h], eax
loc_59d20a:
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_59d21f
mov eax, dword ptr [ecx - 4]
mov dword ptr [esp + 010h], eax
loc_59d21f:
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_59d234
mov eax, dword ptr [ecx - 4]
mov dword ptr [esp + 01Ch], eax
loc_59d234:
fld dword ptr [ecx]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_59d247
mov eax, dword ptr [ecx]
mov dword ptr [esp + 014h], eax
loc_59d247:
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_59d254
fstp st(0)
fld dword ptr [ecx]
loc_59d254:
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_59d269
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], eax
loc_59d269:
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_59d27e
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], eax
loc_59d27e:
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_59d293
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], eax
loc_59d293:
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_59d2a8
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], eax
loc_59d2a8:
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_59d2bd
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 014h], eax
loc_59d2bd:
fcom dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_59d2cc
fstp st(0)
fld dword ptr [ecx + 0Ch]
loc_59d2cc:
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_59d2e1
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esp + 0Ch], eax
loc_59d2e1:
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_59d2f6
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esp + 018h], eax
loc_59d2f6:
fld dword ptr [ecx + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_59d30b
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 010h], eax
loc_59d30b:
fld dword ptr [ecx + 014h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_59d320
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 01Ch], eax
loc_59d320:
fld dword ptr [ecx + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_59d335
mov eax, dword ptr [ecx + 018h]
mov dword ptr [esp + 014h], eax
loc_59d335:
fcom dword ptr [ecx + 018h]
fnstsw ax
test ah, 5
jp short loc_59d344
fstp st(0)
fld dword ptr [ecx + 018h]
loc_59d344:
add ecx, 048h
dec edx
jne near ptr loc_59d1e0
loc_59d34e:
fld dword ptr [esp + 018h]
xor edx, edx
test edi, edi
fadd dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
jle near ptr loc_59d436
xor eax, eax
mov edi, edi
loc_59d390:
mov ecx, dword ptr [esi + 050h]
fld dword ptr [ecx + eax*1]
add ecx, eax
fsub dword ptr [esp + 024h]
inc edx
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 4]
lea ecx, [eax + ecx*1 + 4]
fsub dword ptr [esp + 028h]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 8]
lea ecx, [eax + ecx*1 + 8]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 0Ch]
lea ecx, [eax + ecx*1 + 0Ch]
fsub dword ptr [esp + 024h]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 010h]
lea ecx, [eax + ecx*1 + 010h]
fsub dword ptr [esp + 028h]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 014h]
lea ecx, [eax + ecx*1 + 014h]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 018h]
lea ecx, [eax + ecx*1 + 018h]
fsub dword ptr [esp + 024h]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 01Ch]
lea ecx, [eax + ecx*1 + 01Ch]
fsub dword ptr [esp + 028h]
fstp dword ptr [ecx]
mov ecx, dword ptr [esi + 050h]
fld dword ptr [eax + ecx*1 + 020h]
lea ecx, [eax + ecx*1 + 020h]
fsub dword ptr [esp + 02Ch]
add eax, 048h
fstp dword ptr [ecx]
movzx ecx, word ptr [esi + 04Eh]
cmp edx, ecx
jl near ptr loc_59d390
loc_59d436:
fld dword ptr [esp + 0Ch]
push esi
fsub dword ptr [esp + 028h]
lea edx, [esp + 028h]
push edx
lea eax, [esp + 038h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
push eax
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 028h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
fld dword ptr [esp + 03Ch]
fadd dword ptr [esi + 030h]
add esp, 0Ch
fstp dword ptr [esi + 030h]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr [esp + 038h]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 040h]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_59d502
fld dword ptr [esp + 040h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jp short loc_59d502
fstp st(0)
pop edi
fld dword ptr [esp + 03Ch]
mov byte ptr [esi + 058h], 0
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 05Ch]
pop esi
add esp, 034h
ret 4
loc_59d502:
fcom dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jp short loc_59d52d
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jp short loc_59d52d
fmul dword ptr ds:[unk_858b8c]
pop edi
mov byte ptr [esi + 058h], 1
fstp dword ptr [esi + 05Ch]
pop esi
add esp, 034h
ret 4
loc_59d52d:
fld dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jp short loc_59d55c
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jp short loc_59d55c
fld dword ptr [esp + 8]
mov byte ptr [esi + 058h], 2
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 05Ch]
loc_59d55c:
pop edi
pop esi
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
