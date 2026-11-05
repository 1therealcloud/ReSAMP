.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858c58:byte
public sub_4b2850
public loc_4b2865
public loc_4b2879
public loc_4b2884
public loc_4b28af
public loc_4b28cd
public loc_4b28d0
public loc_4b28e4
public loc_4b2915
.text segment byte public use32 'CODE'
sub_4b2850:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
mov esi, ecx
je short loc_4b2865
mov eax, dword ptr [esi]
call dword ptr [eax + 028h]
cmp eax, edi
jne short loc_4b2879
loc_4b2865:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4b2884
loc_4b2879:
fld dword ptr ds:[fZero]
pop edi
pop esi
ret 8
loc_4b2884:
mov eax, dword ptr [esi]
mov ecx, esi
mov dword ptr [esp + 0Ch], 0447A0000h
call dword ptr [eax + 4]
cmp eax, 03Eh
jne short loc_4b28af
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax]
fsub dword ptr [esi + 020h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 024h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 028h]
jmp short loc_4b28e4
loc_4b28af:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
test eax, eax
je short loc_4b2915
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4b28cd
lea eax, [ecx + 030h]
jmp short loc_4b28d0
loc_4b28cd:
add eax, 4
loc_4b28d0:
mov ecx, dword ptr [esp + 010h]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
loc_4b28e4:
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4b2915
mov dword ptr [esp + 0Ch], 03F800000h
loc_4b2915:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 030h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
pop edi
fldlg2
pop esi
fxch st(1)
fyl2x
fst dword ptr [esp + 8]
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c58]
fsubp st(1), st(0)
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
