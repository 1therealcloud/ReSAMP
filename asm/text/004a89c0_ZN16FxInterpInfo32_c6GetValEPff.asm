.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858cdc:byte
extern unk_859aa0:byte
public _ZN16FxInterpInfo32_c6GetValEPff
public loc_4a89e0
public loc_4a8a0a
public loc_4a8a49
public loc_4a8a60
public loc_4a8a88
public loc_4a8a95
public loc_4a8abf
public loc_4a8ac0
public loc_4a8ac6
public loc_4a8b00
.text segment byte public use32 'CODE'
_ZN16FxInterpInfo32_c6GetValEPff:
push ecx
push ebx
push esi
mov esi, ecx
mov bl, byte ptr [esi + 5]
cmp bl, 1
jne short loc_4a8a0a
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle near ptr loc_4a8ac0
mov ecx, dword ptr [esp + 010h]
mov edi, edi
loc_4a89e0:
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + eax*4]
movsx edx, word ptr [edx]
mov dword ptr [esp + 014h], edx
inc eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [ecx + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
jl short loc_4a89e0
pop esi
pop ebx
pop ecx
ret 8
loc_4a8a0a:
mov al, byte ptr [esi + 4]
test al, al
je short loc_4a8a49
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
loc_4a8a49:
movsx edx, bl
mov ecx, 1
cmp edx, ecx
push edi
jle short loc_4a8a88
mov ebx, dword ptr [esi + 8]
lea edi, [ebx + 2]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a8a60:
movzx eax, word ptr [edi]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4a8ac6
inc ecx
fstp st(0)
add edi, 2
cmp ecx, edx
jl short loc_4a8a60
loc_4a8a88:
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle short loc_4a8abf
mov ecx, dword ptr [esp + 014h]
loc_4a8a95:
mov edx, dword ptr [esi + 0Ch]
movsx edi, byte ptr [esi + 5]
mov edx, dword ptr [edx + eax*4]
movsx edx, word ptr [edx + edi*2 - 2]
mov dword ptr [esp + 018h], edx
inc eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [ecx + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
jl short loc_4a8a95
loc_4a8abf:
pop edi
loc_4a8ac0:
pop esi
pop ebx
pop ecx
ret 8
loc_4a8ac6:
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
jle short loc_4a8abf
mov edi, dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a8b00:
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + eax*4]
movsx ebx, word ptr [edx + ecx*2 - 2]
lea edx, [edx + ecx*2]
movsx edx, word ptr [edx]
mov dword ptr [esp + 018h], ebx
inc eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858cdc]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cdc]
fsub st(0), st(1)
fmul dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp dword ptr [edi + eax*4 - 4]
movsx edx, byte ptr [esi + 6]
cmp eax, edx
fstp st(0)
jl short loc_4a8b00
pop edi
pop esi
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
