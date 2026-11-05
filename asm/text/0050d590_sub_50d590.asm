.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern sub_4c7170:near
extern unk_b6f081:byte
extern unk_b6f19c:byte
public sub_50d590
public loc_50d620
public loc_50d65c
public loc_50d698
public loc_50d6d5
public loc_50d712
public loc_50d74f
public loc_50d78c
.text segment byte public use32 'CODE'
sub_50d590:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [eax + 018h]
push esi
mov esi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push edi
push edx
mov ecx, esi
mov dword ptr [esp + 014h], 0497423F0h
call near ptr sub_4c7170
movzx ecx, byte ptr ds:[unk_b6f081]
mov eax, dword ptr [esi + 034h]
imul ecx, ecx, 0238h
mov edx, dword ptr ds:[Camera]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [eax + 8]
add ecx, offset unk_b6f19c
lea esi, [eax + 4]
mov edi, 2
fld dword ptr [ecx + 0198h]
fmul dword ptr [ecx + 01A4h]
fld dword ptr [ecx + 0194h]
fmul dword ptr [ecx + 01A0h]
faddp st(1), st(0)
fld dword ptr [ecx + 0190h]
fmul dword ptr [ecx + 019Ch]
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [edx + 080h]
lea edx, [eax + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
mov edi, edi
loc_50d620:
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi - 4]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [ecx + 0194h]
fmul dword ptr [esi]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [esi + 8]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d65c
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d65c:
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 0198h]
fld dword ptr [esi + 010h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [edx + 8]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d698
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d698:
fld dword ptr [edx + 018h]
fmul dword ptr [ecx + 0198h]
fld dword ptr [edx + 014h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fld dword ptr [esi + 024h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [edx + 01Ch]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d6d5
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d6d5:
fld dword ptr [edx + 02Ch]
fmul dword ptr [ecx + 0198h]
fld dword ptr [edx + 028h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fld dword ptr [esi + 038h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [edx + 030h]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d712
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d712:
fld dword ptr [edx + 040h]
fmul dword ptr [ecx + 0198h]
fld dword ptr [edx + 03Ch]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [edx + 044h]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d74f
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d74f:
fld dword ptr [edx + 054h]
fmul dword ptr [ecx + 0198h]
fld dword ptr [edx + 050h]
fmul dword ptr [ecx + 0194h]
faddp st(1), st(0)
fld dword ptr [esi + 060h]
fmul dword ptr [ecx + 0190h]
faddp st(1), st(0)
fsub dword ptr [esp + 8]
fsub dword ptr [edx + 058h]
fsub dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50d78c
fstp st(0)
fld dword ptr [esp + 018h]
loc_50d78c:
add esi, 078h
add edx, 078h
dec edi
jne near ptr loc_50d620
pop edi
pop esi
add esp, 0Ch
ret
db 090h
.text ends
end
