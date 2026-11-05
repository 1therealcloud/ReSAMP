.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858b88:byte
extern unk_859aa0:byte
public _ZN17FxInterpInfo255_c6GetValEPff
public loc_4a8ba0
public loc_4a8bca
public loc_4a8c09
public loc_4a8c20
public loc_4a8c48
public loc_4a8c55
public loc_4a8c7f
public loc_4a8c80
public loc_4a8c86
public loc_4a8cc0
.text segment byte public use32 'CODE'
_ZN17FxInterpInfo255_c6GetValEPff:
push ecx
push ebx
push esi
mov esi, ecx
mov bl, byte ptr [esi + 5]
cmp bl, 1
jne short loc_4a8bca
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle near ptr loc_4a8c80
mov ecx, dword ptr [esp + 010h]
mov edi, edi
loc_4a8ba0:
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + eax*4]
movsx edx, word ptr [edx]
mov dword ptr [esp + 014h], edx
inc eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [ecx + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
jl short loc_4a8ba0
pop esi
pop ebx
pop ecx
ret 8
loc_4a8bca:
mov al, byte ptr [esi + 4]
test al, al
je short loc_4a8c09
mov ecx, dword ptr [esi + 8]
movsx eax, bl
movzx edx, word ptr [ecx + eax*2 - 2]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 014h]
fdiv st(0), st(1)
call near ptr __ftol2
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul st(0), st(1)
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fstp st(0)
loc_4a8c09:
movsx edx, bl
mov ecx, 1
cmp edx, ecx
push edi
jle short loc_4a8c48
mov ebx, dword ptr [esi + 8]
lea edi, [ebx + 2]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a8c20:
movzx eax, word ptr [edi]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4a8c86
inc ecx
fstp st(0)
add edi, 2
cmp ecx, edx
jl short loc_4a8c20
loc_4a8c48:
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle short loc_4a8c7f
mov ecx, dword ptr [esp + 014h]
loc_4a8c55:
mov edx, dword ptr [esi + 0Ch]
movsx edi, byte ptr [esi + 5]
mov edx, dword ptr [edx + eax*4]
movsx edx, word ptr [edx + edi*2 - 2]
mov dword ptr [esp + 018h], edx
inc eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [ecx + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
jl short loc_4a8c55
loc_4a8c7f:
pop edi
loc_4a8c80:
pop esi
pop ebx
pop ecx
ret 8
loc_4a8c86:
movzx edx, word ptr [ebx + ecx*2 - 2]
mov dword ptr [esp + 0Ch], edx
mov dl, byte ptr [esi + 6]
xor eax, eax
test dl, dl
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fxch st(2)
fsub st(0), st(1)
fdivp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
jle short loc_4a8c7f
mov edi, dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a8cc0:
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + eax*4]
movsx ebx, word ptr [edx + ecx*2 - 2]
lea edx, [edx + ecx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 018h], ebx
inc eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858b88]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b88]
fsub st(0), st(1)
fmul dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp dword ptr [edi + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
fstp st(0)
jl short loc_4a8cc0
pop edi
pop esi
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
