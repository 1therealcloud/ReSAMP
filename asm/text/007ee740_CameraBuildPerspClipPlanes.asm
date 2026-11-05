.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10_rwInvSqrtf:near
public _CameraBuildPerspClipPlanes
public loc_7ee8fb
.text segment byte public use32 'CODE'
_CameraBuildPerspClipPlanes:
sub esp, 034h
mov edx, dword ptr [esp + 038h]
push ebx
push ebp
push esi
fld dword ptr [edx + 078h]
mov eax, dword ptr [edx + 4]
push edi
fchs
add eax, 050h
lea edi, [edx + 0124h]
fld st(0)
fmul dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(2)
lea esi, [edx + 094h]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 034h]
fld dword ptr [edx + 07Ch]
fmul dword ptr [eax + 010h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [edx + 07Ch]
fmul dword ptr [eax + 014h]
fadd dword ptr [esp + 030h]
fld dword ptr [edx + 07Ch]
fmul dword ptr [eax + 018h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
fld dword ptr [edx + 068h]
fmul dword ptr [eax]
fld dword ptr [edx + 068h]
fmul dword ptr [eax + 4]
fld dword ptr [edx + 068h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 040h]
fld dword ptr [eax + 020h]
fadd st(0), st(2)
fld dword ptr [eax + 024h]
fadd st(0), st(2)
fld dword ptr [eax + 028h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edx + 06Ch]
fmul dword ptr [eax + 010h]
mov ecx, edi
fstp dword ptr [esp + 020h]
fld dword ptr [edx + 06Ch]
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 024h]
fld dword ptr [edx + 06Ch]
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd st(0), st(1)
mov ebx, dword ptr [esp + 014h]
mov dword ptr [ecx], ebx
fstp dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], ebx
fstp dword ptr [esp + 01Ch]
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], ebx
lea ebx, [edi + 0Ch]
fstp dword ptr [esp + 038h]
mov ecx, ebx
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 040h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 020h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 028h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub st(0), st(4)
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ecx], ebp
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
fsub st(0), st(3)
mov dword ptr [ecx + 4], ebp
fstp dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ecx + 8], ebp
fsub st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
mov ebp, dword ptr [esp + 014h]
lea ecx, [edi + 018h]
fstp dword ptr [esp + 018h]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 028h]
mov dword ptr [ecx + 4], ebp
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], ebp
lea ecx, [edi + 024h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd st(0), st(2)
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ecx], ebp
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
fadd st(0), st(1)
mov dword ptr [ecx + 4], ebp
fstp dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 01Ch]
fstp st(0)
mov dword ptr [ecx + 8], ebp
lea ecx, [edi + 038h]
fstp st(0)
mov ebp, 4
loc_7ee8fb:
fld dword ptr [ecx - 038h]
fsub st(0), st(2)
fld dword ptr [ecx - 034h]
fsub st(0), st(2)
fld dword ptr [ecx - 030h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 030h]
fadd st(0), st(4)
fstp dword ptr [ecx - 038h]
fld dword ptr [eax + 034h]
fadd st(0), st(3)
fstp dword ptr [ecx - 034h]
fld dword ptr [eax + 038h]
fadd dword ptr [esp + 034h]
fstp dword ptr [ecx - 030h]
fld dword ptr [edx + 080h]
fmul st(0), st(2)
fadd dword ptr [ecx - 038h]
fstp dword ptr [ecx - 038h]
fld dword ptr [edx + 080h]
fmul st(0), st(1)
fadd dword ptr [ecx - 034h]
fstp dword ptr [ecx - 034h]
fld dword ptr [edx + 080h]
fmul dword ptr [esp + 01Ch]
fadd dword ptr [ecx - 030h]
fstp dword ptr [ecx - 030h]
fld dword ptr [eax + 030h]
fadd st(0), st(4)
fstp dword ptr [ecx - 8]
fld dword ptr [eax + 034h]
fadd st(0), st(3)
fstp dword ptr [ecx - 4]
fld dword ptr [eax + 038h]
fadd dword ptr [esp + 034h]
fstp dword ptr [ecx]
fld dword ptr [edx + 084h]
fmul st(0), st(2)
fadd dword ptr [ecx - 8]
fstp dword ptr [ecx - 8]
fld dword ptr [edx + 084h]
fmul st(0), st(1)
fadd dword ptr [ecx - 4]
fstp dword ptr [ecx - 4]
fstp st(0)
fstp st(0)
fld dword ptr [edx + 084h]
fmul dword ptr [esp + 01Ch]
add ecx, 0Ch
dec ebp
fadd dword ptr [ecx - 0Ch]
fstp dword ptr [ecx - 0Ch]
jne near ptr loc_7ee8fb
lea ecx, [eax + 020h]
mov edx, esi
fstp st(0)
mov ebp, dword ptr [ecx]
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ebp
mov ecx, dword ptr [ecx + 8]
fstp st(0)
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi]
fld dword ptr [eax + 020h]
fmul dword ptr [edi + 030h]
mov ecx, dword ptr [esi + 8]
sar edx, 01Fh
fld dword ptr [edi + 034h]
fmul dword ptr [eax + 024h]
inc dl
faddp st(1), st(0)
sar ecx, 01Fh
fld dword ptr [edi + 038h]
fmul dword ptr [eax + 028h]
mov eax, dword ptr [esi + 4]
mov byte ptr [esi + 010h], dl
faddp st(1), st(0)
sar eax, 01Fh
inc al
inc cl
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
mov byte ptr [esi + 011h], al
mov byte ptr [esi + 012h], cl
fld dword ptr [edi + 4]
fmul st(0), st(2)
mov edx, dword ptr [esi + 014h]
fxch st(3)
fmul dword ptr [edi]
faddp st(3), st(0)
fld dword ptr [edi + 8]
fmul st(0), st(1)
faddp st(3), st(0)
fxch st(2)
fstp dword ptr [esi + 020h]
fstp st(1)
fstp st(0)
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 01Ch]
sar edx, 01Fh
sar eax, 01Fh
inc dl
inc al
sar ecx, 01Fh
inc cl
mov byte ptr [esi + 024h], dl
mov byte ptr [esi + 025h], al
mov byte ptr [esi + 026h], cl
fld dword ptr [ebx]
fsub dword ptr [edi + 03Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 010h]
fsub dword ptr [edi + 040h]
fstp dword ptr [esp + 018h]
fld dword ptr [edi + 014h]
fsub dword ptr [edi + 044h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi + 048h]
fsub dword ptr [edi + 03Ch]
fld dword ptr [edi + 04Ch]
fsub dword ptr [edi + 040h]
fld dword ptr [edi + 050h]
fsub dword ptr [edi + 044h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 010h]
fstp dword ptr [esi + 028h]
fld st(2)
fmul dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fst dword ptr [esp + 048h]
fstp dword ptr [esi + 02Ch]
fmul dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fst dword ptr [esi + 030h]
fld dword ptr [esp + 048h]
fld dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 048h]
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
fld dword ptr [ebx]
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
fmul dword ptr [esp + 020h]
fld st(1)
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fstp dword ptr [esi + 03Ch]
fmul dword ptr [esp + 018h]
fld st(2)
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fst dword ptr [esp + 04Ch]
fstp dword ptr [esi + 040h]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fld st(1)
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fxch st(1)
fstp st(0)
fst dword ptr [esi + 044h]
fld dword ptr [esp + 04Ch]
fld dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fstp st(2)
fstp st(1)
fstp st(0)
push eax
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esi + 03Ch]
fmul st(0), st(1)
fst dword ptr [esi + 03Ch]
fld dword ptr [esi + 040h]
fmul st(0), st(2)
fst dword ptr [esi + 040h]
fld dword ptr [esi + 044h]
fmul st(0), st(3)
fst dword ptr [esi + 044h]
fld dword ptr [ebx]
fmul st(0), st(3)
fld dword ptr [edi + 010h]
fmul st(0), st(3)
mov ecx, dword ptr [esi + 03Ch]
mov edx, dword ptr [esi + 040h]
faddp st(1), st(0)
mov eax, dword ptr [esi + 044h]
sar ecx, 01Fh
fld dword ptr [edi + 014h]
fmul st(0), st(2)
sar edx, 01Fh
faddp st(1), st(0)
inc cl
inc dl
sar eax, 01Fh
fstp dword ptr [esi + 048h]
inc al
mov byte ptr [esi + 04Ch], cl
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
mov byte ptr [esi + 04Dh], dl
mov byte ptr [esi + 04Eh], al
fld dword ptr [edi + 024h]
fsub dword ptr [edi + 054h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi + 028h]
fsub dword ptr [edi + 058h]
fstp dword ptr [esp + 020h]
fld dword ptr [edi + 02Ch]
fsub dword ptr [edi + 05Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [edi + 030h]
fsub dword ptr [edi + 054h]
fld dword ptr [edi + 034h]
fsub dword ptr [edi + 058h]
fld dword ptr [edi + 038h]
fsub dword ptr [edi + 05Ch]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld st(2)
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fst dword ptr [esp + 018h]
fstp dword ptr [esi + 050h]
fld st(2)
fmul dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fst dword ptr [esp + 050h]
fstp dword ptr [esi + 054h]
fmul dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fst dword ptr [esi + 058h]
fld dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 050h]
fstp st(2)
fstp st(1)
fstp st(0)
push ecx
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esi + 050h]
fmul st(0), st(1)
fst dword ptr [esi + 050h]
fld dword ptr [esi + 054h]
fmul st(0), st(2)
fst dword ptr [esi + 054h]
fld dword ptr [esi + 058h]
fmul st(0), st(3)
fst dword ptr [esi + 058h]
fld dword ptr [edi + 028h]
fmul st(0), st(2)
mov edx, dword ptr [esi + 050h]
mov eax, dword ptr [esi + 054h]
fld dword ptr [edi + 024h]
fmul st(0), st(4)
mov ecx, dword ptr [esi + 058h]
faddp st(1), st(0)
sar edx, 01Fh
sar eax, 01Fh
fld dword ptr [edi + 02Ch]
fmul st(0), st(2)
inc dl
inc al
faddp st(1), st(0)
sar ecx, 01Fh
inc cl
mov byte ptr [esi + 060h], dl
fstp dword ptr [esi + 05Ch]
mov byte ptr [esi + 061h], al
mov byte ptr [esi + 062h], cl
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [edi + 048h]
fsub dword ptr [edi + 054h]
fld dword ptr [edi + 04Ch]
fsub dword ptr [edi + 058h]
fld dword ptr [edi + 050h]
fsub dword ptr [edi + 05Ch]
fld st(1)
fmul dword ptr [esp + 028h]
fld st(1)
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fst dword ptr [esp + 01Ch]
fstp dword ptr [esi + 064h]
fmul dword ptr [esp + 020h]
fld st(2)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fst dword ptr [esp + 054h]
fstp dword ptr [esi + 068h]
fxch st(1)
fmul dword ptr [esp + 024h]
fld st(1)
fmul dword ptr [esp + 020h]
fsubp st(1), st(0)
fxch st(1)
fstp st(0)
fst dword ptr [esi + 06Ch]
fld dword ptr [esp + 054h]
fld dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
fstp st(2)
fstp st(1)
fstp st(0)
push edx
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esi + 064h]
fmul st(0), st(1)
fst dword ptr [esi + 064h]
fld dword ptr [esi + 068h]
fmul st(0), st(2)
fst dword ptr [esi + 068h]
fld dword ptr [esi + 06Ch]
fmul st(0), st(3)
fst dword ptr [esi + 06Ch]
fld dword ptr [edi + 028h]
fmul st(0), st(2)
fld dword ptr [edi + 024h]
fmul st(0), st(4)
add esp, 010h
faddp st(1), st(0)
fld dword ptr [edi + 02Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esi + 070h]
fstp st(0)
fstp st(0)
fstp st(0)
mov eax, dword ptr [esi + 064h]
mov ecx, dword ptr [esi + 068h]
mov edx, dword ptr [esi + 06Ch]
pop edi
sar eax, 01Fh
sar ecx, 01Fh
inc al
inc cl
sar edx, 01Fh
inc dl
mov byte ptr [esi + 074h], al
mov byte ptr [esi + 075h], cl
mov byte ptr [esi + 076h], dl
pop esi
pop ebp
fstp st(0)
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
