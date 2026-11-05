.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN9CPathFind18FindRegionForCoorsEff:near
extern _rand:near
extern fOne:byte
extern unk_858978:byte
extern unk_858b3c:byte
extern unk_858c48:byte
extern unk_858ca0:byte
extern unk_8598b0:byte
extern unk_859aa0:byte
public _ZN9CPathFind33GeneratePedCreationCoors_InteriorEffP7CVectorP12CNodeAddressS3_Pf
public loc_44ecd0
public loc_44edc0
public loc_44ee04
public loc_44ef5e
public loc_44ef7a
public loc_44ef8b
public loc_44efab
.text segment byte public use32 'CODE'
_ZN9CPathFind33GeneratePedCreationCoors_InteriorEffP7CVectorP12CNodeAddressS3_Pf:
sub esp, 060h
mov eax, dword ptr [esp + 068h]
push ebx
push ebp
push esi
push edi
mov ebp, ecx
mov ecx, dword ptr [esp + 074h]
push eax
push ecx
mov ecx, ebp
mov dword ptr [esp + 024h], 0
call near ptr _ZN9CPathFind18FindRegionForCoorsEff
mov ebx, dword ptr [esp + 07Ch]
mov esi, eax
mov dword ptr [esp + 020h], esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44ecd0:
mov eax, dword ptr [ebp + esi*4 + 0804h]
test eax, eax
je near ptr loc_44ef8b
mov eax, dword ptr [ebp + esi*4 + 011E4h]
test eax, eax
je near ptr loc_44ef8b
call near ptr _rand
sar eax, 6
cdq
idiv dword ptr [ebp + esi*4 + 011E4h]
mov ecx, dword ptr [ebp + esi*4 + 010C4h]
mov eax, dword ptr [ebp + esi*4 + 0804h]
add edx, ecx
imul edx, edx, 01Ch
add edx, eax
mov edi, edx
movsx edx, word ptr [edi + 8]
movsx eax, word ptr [edi + 0Ah]
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858c48]
fst dword ptr [esp + 04Ch]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fld st(0)
fld dword ptr [esp + 078h]
fsubr st(0), st(2)
fxch st(1)
fsub dword ptr [esp + 078h]
fmulp st(1), st(0)
fxch st(2)
fsub dword ptr [esp + 074h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 074h]
fmulp st(1), st(0)
faddp st(2), st(0)
fxch st(1)
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_44ef8b
movsx ecx, word ptr [edi + 0Ch]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
jne near ptr loc_44ef8b
xor eax, eax
mov al, byte ptr [edi + 018h]
and eax, 0Fh
mov dword ptr [esp + 024h], eax
je near ptr loc_44ef8b
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 018h], ecx
jle near ptr loc_44ef8b
jmp short loc_44edc0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_44edc0:
movsx edx, word ptr [edi + 010h]
mov eax, dword ptr [ebp + esi*4 + 0A44h]
add edx, ecx
mov eax, dword ptr [eax + edx*4]
db 066h,03Dh,040h,00h ; cmp ax, 0x40
mov dword ptr [esp + 014h], eax
jae near ptr loc_44ef7a
movzx edx, ax
mov eax, dword ptr [ebp + edx*4 + 0804h]
test eax, eax
je near ptr loc_44ef7a
mov esi, dword ptr [esp + 014h]
shr esi, 010h
imul esi, esi, 01Ch
add esi, eax
mov dword ptr [esp + 014h], 0
loc_44ee04:
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov eax, dword ptr [esp + 088h]
fmul dword ptr ds:[unk_859aa0]
fld st(0)
fstp dword ptr [eax]
movsx ecx, word ptr [esi + 8]
movsx edx, word ptr [esi + 0Ah]
movsx eax, word ptr [esi + 0Ch]
mov dword ptr [esp + 010h], ecx
movsx ecx, word ptr [edi + 8]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [edi + 0Ah]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
movsx eax, word ptr [edi + 0Ch]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 060h]
fld st(2)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 040h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 060h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
mov ecx, ebx
fstp dword ptr [esp + 048h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 06Ch]
fld dword ptr ds:[fOne]
fsub st(0), st(4)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
fadd st(0), st(1)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
fld dword ptr [ebx + 8]
fadd dword ptr ds:[unk_858ca0]
mov edx, dword ptr [ebx]
push 0
lea eax, [esp + 080h]
push eax
push ecx
mov ecx, dword ptr [ebx + 4]
fstp dword ptr [esp]
push ecx
push edx
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 090h]
add esp, 014h
test al, al
je short loc_44ef5e
fld st(0)
fsub dword ptr [ebx + 8]
fabs
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jnp short loc_44efab
loc_44ef5e:
mov eax, dword ptr [esp + 014h]
fstp st(0)
inc eax
cmp eax, 5
mov dword ptr [esp + 014h], eax
jl near ptr loc_44ee04
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 020h]
loc_44ef7a:
mov eax, dword ptr [esp + 024h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 018h], ecx
jl near ptr loc_44edc0
loc_44ef8b:
mov eax, dword ptr [esp + 01Ch]
inc eax
cmp eax, 0C8h
mov dword ptr [esp + 01Ch], eax
jl near ptr loc_44ecd0
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 060h
ret 018h
loc_44efab:
pop edi
fstp dword ptr [ebx + 8]
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 060h
ret 018h
db 090h,090h,090h,090h,090h,090h
.text ends
end
