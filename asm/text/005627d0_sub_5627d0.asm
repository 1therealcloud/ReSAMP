.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern unk_863a3c:byte
public sub_5627d0
public loc_5627ec
public loc_5627fb
public loc_56280a
public loc_562819
public loc_562828
public loc_562837
public loc_562846
public loc_562855
public loc_562864
public loc_562873
public loc_5628a6
public loc_5628a9
public loc_5628b9
public loc_5628c9
public loc_5628cc
public loc_562906
public loc_562909
public loc_562943
public loc_562946
public loc_562980
public loc_562983
public loc_5629bb
public loc_5629c0
public loc_5629d0
public loc_5629d3
public loc_562a02
public loc_562a13
public loc_562a28
public loc_562a3b
public loc_562a4f
public loc_562a63
public loc_562a76
public loc_562a80
public loc_562a84
public loc_562a97
public loc_562a9c
public loc_562abb
public loc_562ac4
public loc_562ad3
public loc_562ae8
public loc_562aea
.text segment byte public use32 'CODE'
sub_5627d0:
mov eax, dword ptr [ecx + 01F4h]
sub esp, 078h
push ebx
push ebp
push esi
xor ebx, ebx
test eax, eax
push edi
je short loc_5627ec
mov dword ptr [esp + 010h], eax
mov ebx, 1
loc_5627ec:
mov eax, dword ptr [ecx + 01F8h]
test eax, eax
je short loc_5627fb
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_5627fb:
mov eax, dword ptr [ecx + 01FCh]
test eax, eax
je short loc_56280a
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_56280a:
mov eax, dword ptr [ecx + 0200h]
test eax, eax
je short loc_562819
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562819:
mov eax, dword ptr [ecx + 0204h]
test eax, eax
je short loc_562828
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562828:
mov eax, dword ptr [ecx + 0208h]
test eax, eax
je short loc_562837
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562837:
mov eax, dword ptr [ecx + 020Ch]
test eax, eax
je short loc_562846
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562846:
mov eax, dword ptr [ecx + 0210h]
test eax, eax
je short loc_562855
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562855:
mov eax, dword ptr [ecx + 0214h]
test eax, eax
je short loc_562864
mov dword ptr [esp + ebx*4 + 010h], eax
inc ebx
loc_562864:
mov ecx, dword ptr [ecx + 0218h]
test ecx, ecx
je short loc_562873
mov dword ptr [esp + ebx*4 + 010h], ecx
inc ebx
loc_562873:
mov eax, 07F7FFFFFh
mov ecx, 0Ah
lea edi, [esp + 038h]
rep stosd
xor eax, eax
mov ecx, 0Ah
lea edi, [esp + 060h]
push -1
rep stosd
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_5628a6
lea eax, [ecx + 030h]
jmp short loc_5628a9
loc_5628a6:
add eax, 4
loc_5628a9:
xor ecx, ecx
cmp ebx, 4
jl near ptr loc_5629bb
mov edi, 3
loc_5628b9:
mov edx, dword ptr [esp + ecx*4 + 010h]
mov esi, dword ptr [edx + 014h]
test esi, esi
je short loc_5628c9
lea edx, [esi + 030h]
jmp short loc_5628cc
loc_5628c9:
add edx, 4
loc_5628cc:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
mov edx, dword ptr [esp + ecx*4 + 014h]
mov esi, dword ptr [edx + 014h]
test esi, esi
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + ecx*4 + 038h]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_562906
lea edx, [esi + 030h]
jmp short loc_562909
loc_562906:
add edx, 4
loc_562909:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
mov edx, dword ptr [esp + ecx*4 + 018h]
mov esi, dword ptr [edx + 014h]
test esi, esi
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + ecx*4 + 03Ch]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_562943
lea edx, [esi + 030h]
jmp short loc_562946
loc_562943:
add edx, 4
loc_562946:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
mov edx, dword ptr [esp + ecx*4 + 01Ch]
mov esi, dword ptr [edx + 014h]
test esi, esi
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + ecx*4 + 040h]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_562980
lea edx, [esi + 030h]
jmp short loc_562983
loc_562980:
add edx, 4
loc_562983:
fld dword ptr [eax]
add edi, 4
fsub dword ptr [edx]
add ecx, 4
cmp edi, ebx
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + ecx*4 + 034h]
fstp st(0)
fstp st(0)
fstp st(0)
jl near ptr loc_5628b9
loc_5629bb:
cmp ecx, ebx
jge short loc_562a02
nop
loc_5629c0:
mov edx, dword ptr [esp + ecx*4 + 010h]
mov esi, dword ptr [edx + 014h]
test esi, esi
je short loc_5629d0
lea edx, [esi + 030h]
jmp short loc_5629d3
loc_5629d0:
add edx, 4
loc_5629d3:
fld dword ptr [eax]
inc ecx
cmp ecx, ebx
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + ecx*4 + 034h]
fstp st(0)
fstp st(0)
fstp st(0)
jl short loc_5629c0
loc_562a02:
mov ebp, dword ptr [esp + 090h]
xor edi, edi
test ebp, ebp
jle near ptr loc_562ac4
loc_562a13:
fld dword ptr ds:[unk_863a3c]
or edx, 0FFFFFFFFh
xor ecx, ecx
cmp ebx, 4
jl short loc_562a80
mov esi, 3
loc_562a28:
fcom dword ptr [esp + ecx*4 + 038h]
fnstsw ax
test ah, 041h
jne short loc_562a3b
fstp st(0)
mov edx, ecx
fld dword ptr [esp + ecx*4 + 038h]
loc_562a3b:
fcom dword ptr [esp + ecx*4 + 03Ch]
fnstsw ax
test ah, 041h
jne short loc_562a4f
fstp st(0)
lea edx, [esi - 2]
fld dword ptr [esp + ecx*4 + 03Ch]
loc_562a4f:
fcom dword ptr [esp + ecx*4 + 040h]
fnstsw ax
test ah, 041h
jne short loc_562a63
fstp st(0)
lea edx, [esi - 1]
fld dword ptr [esp + ecx*4 + 040h]
loc_562a63:
fcom dword ptr [esp + ecx*4 + 044h]
fnstsw ax
test ah, 041h
jne short loc_562a76
fstp st(0)
mov edx, esi
fld dword ptr [esp + ecx*4 + 044h]
loc_562a76:
add esi, 4
add ecx, 4
cmp esi, ebx
jl short loc_562a28
loc_562a80:
cmp ecx, ebx
jge short loc_562a9c
loc_562a84:
fcom dword ptr [esp + ecx*4 + 038h]
fnstsw ax
test ah, 041h
jne short loc_562a97
fstp st(0)
mov edx, ecx
fld dword ptr [esp + ecx*4 + 038h]
loc_562a97:
inc ecx
cmp ecx, ebx
jl short loc_562a84
loc_562a9c:
cmp edx, -1
fstp st(0)
je short loc_562abb
mov eax, dword ptr [esp + edx*4 + 010h]
mov dword ptr [esp + edi*4 + 060h], eax
mov dword ptr [esp + edx*4 + 010h], 0
mov dword ptr [esp + edx*4 + 038h], 07F7FFFFFh
loc_562abb:
inc edi
cmp edi, ebp
jl near ptr loc_562a13
loc_562ac4:
xor al, al
xor ecx, ecx
test ebp, ebp
jle short loc_562aea
mov edx, dword ptr [esp + 08Ch]
loc_562ad3:
cmp dword ptr [esp + ecx*4 + 060h], edx
je short loc_562ae8
inc ecx
cmp ecx, ebp
jl short loc_562ad3
pop edi
pop esi
pop ebp
pop ebx
add esp, 078h
ret 8
loc_562ae8:
mov al, 1
loc_562aea:
pop edi
pop esi
pop ebp
pop ebx
add esp, 078h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
