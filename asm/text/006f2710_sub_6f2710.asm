.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern fOne:byte
extern fZero:byte
extern unk_858628:byte
extern unk_859aec:byte
extern unk_866d14:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_c27994:byte
extern unk_c27998:byte
extern unk_c2799c:byte
extern unk_c279a0:byte
public sub_6f2710
public loc_6f2742
public loc_6f2751
public loc_6f2756
public loc_6f2790
public loc_6f2792
public loc_6f27ae
public loc_6f27b2
public loc_6f2801
public loc_6f2814
public loc_6f2817
public loc_6f288f
public loc_6f28a1
public loc_6f28af
public loc_6f28b2
public loc_6f28c4
public loc_6f28c7
public loc_6f28ef
public loc_6f28f1
public loc_6f2916
public loc_6f2920
public loc_6f2924
public loc_6f292e
public loc_6f2938
.text segment byte public use32 'CODE'
sub_6f2710:
sub esp, 01Ch
xor eax, eax
mov dword ptr ds:[unk_c27994], eax
mov dword ptr ds:[unk_c27998], eax
mov dword ptr ds:[unk_c2799c], eax
push ebx
mov dword ptr ds:[unk_c279a0], eax
mov eax, dword ptr ds:[unk_b6f03c]
push esi
xor esi, esi
test eax, eax
mov dword ptr [esp + 014h], esi
lea ecx, [eax + 030h]
jne short loc_6f2742
mov ecx, offset unk_b6f02c
loc_6f2742:
test eax, eax
mov ecx, dword ptr [ecx]
mov dword ptr [esp + 018h], ecx
je short loc_6f2751
add eax, 030h
jmp short loc_6f2756
loc_6f2751:
mov eax, offset unk_b6f02c
loc_6f2756:
fld dword ptr ds:[unk_b6f9ac]
mov edx, dword ptr [eax + 4]
fld dword ptr ds:[unk_b6f9b0]
mov dword ptr [esp + 01Ch], edx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6f2790
fdivr dword ptr ds:[fOne]
fld st(0)
fmulp st(3), st(0)
fmulp st(1), st(0)
jmp short loc_6f2792
loc_6f2790:
fstp st(0)
loc_6f2792:
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ebx, dword ptr [eax + 8]
test ebx, ebx
je near ptr loc_6f292e
push ebp
mov edx, ebx
push edi
imul edx, edx, 0A18h
jmp short loc_6f27b2
loc_6f27ae:
mov esi, dword ptr [esp + 01Ch]
loc_6f27b2:
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [eax + 4]
dec ebx
sub edx, 0A18h
test byte ptr [ebx + ecx*1], 080h
mov dword ptr [esp + 028h], edx
jne near ptr loc_6f2924
mov edi, dword ptr [eax]
add edi, edx
je near ptr loc_6f2924
cmp dword ptr [edi + 0590h], 5
jne near ptr loc_6f2924
cmp word ptr [edi + 0644h], 0
jbe near ptr loc_6f2924
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6f2801
lea ecx, [edi + 4]
loc_6f2801:
test eax, eax
fld dword ptr [ecx]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
je short loc_6f2814
add eax, 030h
jmp short loc_6f2817
loc_6f2814:
lea eax, [edi + 4]
loc_6f2817:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fst dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fmul st(0), st(3)
faddp st(1), st(0)
fcom dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
je near ptr loc_6f2938
fcomp dword ptr ds:[unk_866d14]
fnstsw ax
test ah, 5
jnp near ptr loc_6f2924
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859aec]
fnstsw ax
test ah, 041h
je near ptr loc_6f2924
cmp si, 4
jge short loc_6f288f
movsx eax, si
inc esi
mov dword ptr [eax*4 + unk_c27994], edi
mov dword ptr [esp + 01Ch], esi
jmp near ptr loc_6f2924
loc_6f288f:
or ebp, 0FFFFFFFFh
mov dword ptr [esp + 018h], 0497423FEh
xor edx, edx
mov esi, offset unk_c27994
loc_6f28a1:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6f28af
add ecx, 030h
jmp short loc_6f28b2
loc_6f28af:
lea ecx, [eax + 4]
loc_6f28b2:
fld dword ptr [ecx]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fsub dword ptr [esp + 020h]
je short loc_6f28c4
lea eax, [ecx + 030h]
jmp short loc_6f28c7
loc_6f28c4:
add eax, 4
loc_6f28c7:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6f28ef
fstp dword ptr [esp + 018h]
mov ebp, edx
jmp short loc_6f28f1
loc_6f28ef:
fstp st(0)
loc_6f28f1:
inc edx
add esi, 4
cmp dx, 4
jl short loc_6f28a1
cmp bp, -1
je short loc_6f2920
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp short loc_6f2916
test byte ptr [edi + 036h], 0F8h
jne short loc_6f2920
loc_6f2916:
movsx ecx, bp
mov dword ptr [ecx*4 + unk_c27994], edi
loc_6f2920:
mov edx, dword ptr [esp + 028h]
loc_6f2924:
test ebx, ebx
jne near ptr loc_6f27ae
pop edi
pop ebp
loc_6f292e:
fstp st(0)
pop esi
fstp st(0)
pop ebx
add esp, 01Ch
ret
loc_6f2938:
fstp st(0)
jmp short loc_6f2924
db 090h,090h,090h,090h
.text ends
end
