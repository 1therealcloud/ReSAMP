.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_8d32c8:byte
extern unk_c1c858:byte
extern unk_c1c85c:byte
extern unk_c1c860:byte
extern unk_c1c864:byte
extern unk_c1c868:byte
extern unk_c1c86c:byte
extern unk_c1c870:byte
public sub_6c2970
public loc_6c2983
public loc_6c29bf
public loc_6c29e1
public loc_6c2a81
.text segment byte public use32 'CODE'
sub_6c2970:
mov al, byte ptr ds:[unk_c1c870]
sub esp, 024h
test al, 1
jne short loc_6c2983
or dword ptr ds:[unk_c1c870], 1
loc_6c2983:
mov edx, dword ptr [esp + 028h]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 084h]
fabs
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8d32c8]
fsubp st(1), st(0)
fst dword ptr ds:[unk_c1c86c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c29bf
fld dword ptr ds:[fZero]
add esp, 024h
ret 8
loc_6c29bf:
mov al, byte ptr [ecx + 0BAh]
test al, al
je short loc_6c29e1
fld dword ptr ds:[unk_8d32c8]
fmul dword ptr ds:[unk_c1c86c]
fld st(0)
fmul st(0), st(1)
fstp dword ptr ds:[unk_c1c86c]
fstp st(0)
loc_6c29e1:
fld dword ptr ds:[unk_c1c86c]
fadd dword ptr [ecx + 0BCh]
fstp dword ptr [ecx + 0BCh]
fld dword ptr [edx + 8]
fadd dword ptr [ecx + 084h]
fmul dword ptr [ecx + 0B0h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr ds:[unk_c1c868]
fld dword ptr [ecx + 0A8h]
fmul dword ptr [edx]
fstp dword ptr ds:[unk_c1c860]
fld dword ptr [ecx + 0ACh]
fmul dword ptr [edx + 4]
fstp dword ptr ds:[unk_c1c864]
mov al, byte ptr [ecx + 0B8h]
test al, al
je short loc_6c2a81
fld dword ptr ds:[unk_c1c860]
fmul dword ptr ds:[fMinusOne]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
fld dword ptr ds:[unk_c1c864]
mov dword ptr ds:[unk_c1c860], eax
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_c1c868]
mov edx, dword ptr [esp + 4]
fmul dword ptr ds:[fMinusOne]
mov dword ptr ds:[unk_c1c864], edx
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_c1c868], eax
loc_6c2a81:
fld dword ptr ds:[fOne]
fdiv dword ptr [ecx + 088h]
fstp dword ptr ds:[unk_c1c85c]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_c1c85c]
fstp dword ptr ds:[unk_c1c858]
fld dword ptr ds:[unk_c1c85c]
fmul dword ptr ds:[unk_c1c860]
fld dword ptr ds:[unk_c1c85c]
fmul dword ptr ds:[unk_c1c864]
fld dword ptr ds:[unk_c1c85c]
fmul dword ptr ds:[unk_c1c868]
fstp dword ptr [esp + 8]
fld dword ptr ds:[unk_c1c86c]
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_c1c86c]
fstp st(1)
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_c1c86c]
fld dword ptr ds:[unk_c1c858]
fmul dword ptr [ecx + 0C0h]
fld dword ptr ds:[unk_c1c858]
fmul dword ptr [ecx + 0C4h]
fld dword ptr ds:[unk_c1c858]
fmul dword ptr [ecx + 0C8h]
mov byte ptr [ecx + 098h], 1
fstp dword ptr [esp + 020h]
fxch st(1)
fadd dword ptr [esp + 0Ch]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov dword ptr [ecx + 0C0h], edx
fadd st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 020h]
mov eax, dword ptr [esp + 4]
fadd st(0), st(1)
mov dword ptr [ecx + 0C4h], eax
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fstp st(0)
mov dword ptr [ecx + 0C8h], edx
fstp st(0)
fld dword ptr [ecx + 088h]
fadd dword ptr ds:[fOne]
fstp dword ptr [ecx + 088h]
fld dword ptr ds:[unk_c1c86c]
add esp, 024h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
