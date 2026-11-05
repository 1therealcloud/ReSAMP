.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10_rwInvSqrtf:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern fOne:byte
public _CameraBuildParallelClipPlanes
.text segment byte public use32 'CODE'
_CameraBuildParallelClipPlanes:
sub esp, 01Ch
mov eax, dword ptr [esp + 020h]
push ebx
push esi
push edi
fld dword ptr [eax + 068h]
fld dword ptr [eax + 080h]
fld dword ptr [eax + 084h]
mov ebx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 06Ch]
fst dword ptr [esp + 014h]
fld dword ptr [eax + 078h]
mov edx, dword ptr [eax + 07Ch]
lea edi, [eax + 0124h]
fchs
fstp dword ptr [esp + 0Ch]
fld st(1)
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 02Ch], ecx
fstp dword ptr [edi + 02Ch]
fld st(1)
add ebx, 050h
lea esi, [eax + 094h]
fstp dword ptr [edi + 020h]
fld st(1)
push ebx
push 8
fstp dword ptr [edi + 014h]
fld st(1)
push edi
push edi
fstp dword ptr [edi + 8]
fst dword ptr [edi + 05Ch]
fst dword ptr [edi + 050h]
fst dword ptr [edi + 044h]
fstp dword ptr [edi + 038h]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
fld st(0)
fadd st(0), st(2)
fst dword ptr [edi + 024h]
fstp dword ptr [edi]
fsub st(0), st(1)
fst dword ptr [edi + 018h]
fstp dword ptr [edi + 0Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 024h]
fst dword ptr [esp + 024h]
fmul dword ptr [esp + 01Ch]
fld st(0)
fadd st(0), st(2)
fst dword ptr [edi + 054h]
fstp dword ptr [edi + 030h]
fsubrp st(1), st(0)
fst dword ptr [edi + 048h]
fstp dword ptr [edi + 03Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fst dword ptr [edi + 010h]
fstp dword ptr [edi + 4]
fsub dword ptr [esp + 03Ch]
fst dword ptr [edi + 028h]
fstp dword ptr [edi + 01Ch]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fst dword ptr [edi + 040h]
fstp dword ptr [edi + 034h]
fsub dword ptr [esp + 03Ch]
fst dword ptr [edi + 058h]
fstp dword ptr [edi + 04Ch]
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add ebx, 020h
mov eax, esi
mov ecx, dword ptr [ebx]
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ebx + 8]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi]
fld dword ptr [esi + 4]
fmul dword ptr [edi + 034h]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
sar edx, 01Fh
fld dword ptr [edi + 030h]
fmul dword ptr [esi]
sar eax, 01Fh
faddp st(1), st(0)
inc dl
inc al
sar ecx, 01Fh
fld dword ptr [edi + 038h]
fmul dword ptr [esi + 8]
inc cl
mov byte ptr [esi + 010h], dl
faddp st(1), st(0)
mov byte ptr [esi + 011h], al
mov byte ptr [esi + 012h], cl
fstp dword ptr [esi + 0Ch]
fld dword ptr [esi]
fchs
fst dword ptr [esi + 014h]
fld dword ptr [esi + 4]
fchs
fst dword ptr [esi + 018h]
fld dword ptr [esi + 8]
fchs
fst dword ptr [esi + 01Ch]
fld dword ptr [edi + 4]
fmul st(0), st(2)
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 018h]
sar edx, 01Fh
fxch st(3)
fmul dword ptr [edi]
inc dl
faddp st(3), st(0)
sar eax, 01Fh
fld dword ptr [edi + 8]
fmul st(0), st(1)
mov byte ptr [esi + 024h], dl
inc al
faddp st(3), st(0)
fxch st(2)
fstp dword ptr [esi + 020h]
fstp st(1)
fstp st(0)
mov ecx, dword ptr [esi + 01Ch]
mov byte ptr [esi + 025h], al
sar ecx, 01Fh
inc cl
mov byte ptr [esi + 026h], cl
fld dword ptr [edi + 0Ch]
fsub dword ptr [edi + 03Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [edi + 010h]
fsub dword ptr [edi + 040h]
fstp dword ptr [esp + 030h]
fld dword ptr [edi + 014h]
fsub dword ptr [edi + 044h]
fstp dword ptr [esp + 034h]
fld dword ptr [edi + 048h]
fsub dword ptr [edi + 03Ch]
fld dword ptr [edi + 04Ch]
fsub dword ptr [edi + 040h]
fld dword ptr [edi + 050h]
fsub dword ptr [edi + 044h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [esp + 034h]
fsubp st(1), st(0)
fst dword ptr [esp + 028h]
fstp dword ptr [esi + 028h]
fld st(2)
fmul dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [esp + 02Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 03Ch]
fstp dword ptr [esi + 02Ch]
fmul dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 030h]
fsubp st(1), st(0)
fst dword ptr [esi + 030h]
fld dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
fstp st(2)
fstp st(1)
fstp st(0)
push edx
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esi + 028h]
fmul st(0), st(1)
fst dword ptr [esi + 028h]
fld dword ptr [esi + 02Ch]
fmul st(0), st(2)
fst dword ptr [esi + 02Ch]
fld dword ptr [esi + 030h]
fmul st(0), st(3)
fst dword ptr [esi + 030h]
fld dword ptr [edi + 010h]
fmul st(0), st(2)
fld dword ptr [edi + 0Ch]
fmul st(0), st(4)
mov eax, dword ptr [esi + 028h]
mov ecx, dword ptr [esi + 02Ch]
faddp st(1), st(0)
mov edx, dword ptr [esi + 030h]
sar eax, 01Fh
fld dword ptr [edi + 014h]
fmul st(0), st(2)
sar ecx, 01Fh
faddp st(1), st(0)
inc al
inc cl
sar edx, 01Fh
fstp dword ptr [esi + 034h]
inc dl
mov byte ptr [esi + 038h], al
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
mov byte ptr [esi + 039h], cl
mov byte ptr [esi + 03Ah], dl
fld dword ptr [edi + 030h]
fsub dword ptr [edi + 03Ch]
fld dword ptr [edi + 034h]
fsub dword ptr [edi + 040h]
fld dword ptr [edi + 038h]
fsub dword ptr [edi + 044h]
fld st(1)
fmul dword ptr [esp + 038h]
fld st(1)
fmul dword ptr [esp + 034h]
fsubp st(1), st(0)
fst dword ptr [esp + 02Ch]
fstp dword ptr [esi + 03Ch]
fmul dword ptr [esp + 030h]
fld st(2)
fmul dword ptr [esp + 038h]
fsubp st(1), st(0)
fst dword ptr [esp + 040h]
fstp dword ptr [esi + 040h]
fxch st(1)
fmul dword ptr [esp + 034h]
fld st(1)
fmul dword ptr [esp + 030h]
fsubp st(1), st(0)
fxch st(1)
fstp st(0)
fst dword ptr [esi + 044h]
fld dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fstp st(2)
fstp st(1)
fstp st(0)
push eax
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esi + 03Ch]
fmul st(0), st(1)
fst dword ptr [esi + 03Ch]
fld dword ptr [esi + 040h]
add esp, 018h
fmul st(0), st(2)
mov eax, dword ptr [esi + 03Ch]
sar eax, 01Fh
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 044h]
mov ecx, dword ptr [esp + 02Ch]
inc al
fmul st(0), st(2)
mov dword ptr [esi + 040h], ecx
sar ecx, 01Fh
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
inc cl
mov dword ptr [esi + 044h], edx
fld dword ptr [edi + 010h]
fmul dword ptr [esp + 02Ch]
sar edx, 01Fh
inc dl
fld dword ptr [edi + 0Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [edi + 014h]
fmul dword ptr [esp + 0Ch]
mov byte ptr [esi + 04Ch], al
mov byte ptr [esi + 04Dh], cl
faddp st(1), st(0)
mov byte ptr [esi + 04Eh], dl
fstp dword ptr [esi + 048h]
fld dword ptr [esi + 028h]
fchs
fst dword ptr [esi + 050h]
fld dword ptr [esi + 02Ch]
fchs
fst dword ptr [esi + 054h]
fld dword ptr [esi + 030h]
fchs
fst dword ptr [esi + 058h]
fld dword ptr [edi + 024h]
fmul st(0), st(3)
mov eax, dword ptr [esi + 050h]
sar eax, 01Fh
fld dword ptr [edi + 028h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [edi + 02Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esi + 05Ch]
fstp st(0)
fstp st(0)
fstp st(0)
mov ecx, dword ptr [esi + 054h]
mov edx, dword ptr [esi + 058h]
fchs
fstp st(1)
fst dword ptr [esi + 064h]
fld dword ptr [esp + 02Ch]
fchs
fst dword ptr [esi + 068h]
fld dword ptr [esp + 0Ch]
sar ecx, 01Fh
inc al
inc cl
sar edx, 01Fh
inc dl
mov byte ptr [esi + 060h], al
fchs
fst dword ptr [esi + 06Ch]
mov byte ptr [esi + 061h], cl
mov byte ptr [esi + 062h], dl
fld dword ptr [edi + 024h]
fmul st(0), st(3)
mov eax, dword ptr [esi + 064h]
mov ecx, dword ptr [esi + 068h]
mov edx, dword ptr [esi + 06Ch]
fld dword ptr [edi + 028h]
fmul st(0), st(3)
sar eax, 01Fh
faddp st(1), st(0)
sar ecx, 01Fh
inc al
inc cl
fld dword ptr [edi + 02Ch]
fmul st(0), st(2)
sar edx, 01Fh
faddp st(1), st(0)
inc dl
mov byte ptr [esi + 074h], al
mov byte ptr [esi + 075h], cl
mov byte ptr [esi + 076h], dl
fstp dword ptr [esi + 070h]
pop edi
pop esi
fstp st(0)
fstp st(0)
fstp st(0)
pop ebx
add esp, 01Ch
ret
.text ends
end
