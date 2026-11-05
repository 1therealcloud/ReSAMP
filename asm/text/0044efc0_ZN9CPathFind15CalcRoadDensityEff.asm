.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858a14:byte
extern unk_858c48:byte
extern unk_858fc0:byte
public _ZN9CPathFind15CalcRoadDensityEff
public loc_44efe0
public loc_44f004
public loc_44f086
public loc_44f13e
public loc_44f140
public loc_44f151
public loc_44f167
.text segment byte public use32 'CODE'
_ZN9CPathFind15CalcRoadDensityEff:
sub esp, 018h
fld dword ptr ds:[fZero]
push ebx
push ebp
push esi
push edi
lea ebp, [ecx + 0804h]
mov dword ptr [esp + 020h], 040h
jmp short loc_44efe0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_44efe0:
mov edx, dword ptr [ebp]
test edx, edx
je near ptr loc_44f167
mov eax, dword ptr [ebp + 08C0h]
test eax, eax
jle near ptr loc_44f167
lea esi, [edx + 0Ah]
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], eax
loc_44f004:
movsx eax, word ptr [esi - 2]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 010h]
fsub dword ptr [esp + 02Ch]
fabs
fcomp dword ptr ds:[unk_858a14]
fnstsw ax
test ah, 5
jp near ptr loc_44f151
movsx edx, word ptr [esi]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 014h]
fsub dword ptr [esp + 030h]
fabs
fcomp dword ptr ds:[unk_858a14]
fnstsw ax
test ah, 5
jp near ptr loc_44f151
xor edx, edx
mov dl, byte ptr [esi + 0Eh]
test dl, 0Fh
je near ptr loc_44f151
and edx, 0Fh
jle near ptr loc_44f151
movsx eax, word ptr [esi + 6]
mov edi, dword ptr [ebp + 0240h]
lea esi, [eax + eax*1]
lea edi, [edi + eax*4]
mov ebx, edx
loc_44f086:
mov eax, dword ptr [edi]
mov dword ptr [esp + 024h], eax
movzx eax, ax
mov edx, dword ptr [ecx + eax*4 + 0804h]
test edx, edx
je near ptr loc_44f140
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
movsx eax, word ptr [eax + 0Ah]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [ebp + 05A0h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
movzx eax, word ptr [esi + edx*1]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
mov edx, eax
fld dword ptr [esp + 014h]
shr edx, 0Ah
cmp dword ptr [ecx + edx*4 + 0804h], 0
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
je short loc_44f13e
mov edx, dword ptr [ecx + edx*4 + 0924h]
and eax, 03FFh
imul eax, eax, 0Eh
mov al, byte ptr [edx + eax*1 + 0Bh]
mov dl, al
and dl, 7
movzx edx, dl
mov dword ptr [esp + 024h], edx
shr al, 3
fild dword ptr [esp + 024h]
and al, 7
movzx eax, al
fmul st(0), st(1)
mov dword ptr [esp + 024h], eax
faddp st(2), st(0)
fild dword ptr [esp + 024h]
fmul st(0), st(1)
faddp st(2), st(0)
loc_44f13e:
fstp st(0)
loc_44f140:
add edi, 4
add esi, 2
dec ebx
jne near ptr loc_44f086
mov esi, dword ptr [esp + 018h]
loc_44f151:
mov eax, dword ptr [esp + 01Ch]
add esi, 01Ch
dec eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_44f004
loc_44f167:
mov eax, dword ptr [esp + 020h]
add ebp, 4
dec eax
mov dword ptr [esp + 020h], eax
jne near ptr loc_44efe0
fmul dword ptr ds:[unk_858fc0]
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
