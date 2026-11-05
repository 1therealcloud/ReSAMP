.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859aa0:byte
public _ZN19FxInterpInfoFloat_c6GetValEPff
public loc_4a8490
public loc_4a84aa
public loc_4a84e9
public loc_4a8500
public loc_4a8528
public loc_4a8535
public loc_4a854f
public loc_4a8550
public loc_4a8556
public loc_4a8590
.text segment byte public use32 'CODE'
_ZN19FxInterpInfoFloat_c6GetValEPff:
push ecx
push ebx
push esi
mov esi, ecx
mov bl, byte ptr [esi + 5]
cmp bl, 1
jne short loc_4a84aa
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle near ptr loc_4a8550
mov ecx, dword ptr [esp + 010h]
mov edi, edi
loc_4a8490:
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + eax*4]
mov edx, dword ptr [edx]
mov dword ptr [ecx + eax*4], edx
movsx edx, byte ptr [esi + 6]
inc eax
cmp eax, edx
jl short loc_4a8490
pop esi
pop ebx
pop ecx
ret 8
loc_4a84aa:
mov al, byte ptr [esi + 4]
test al, al
je short loc_4a84e9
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
loc_4a84e9:
movsx ecx, bl
mov edx, 1
cmp ecx, edx
push edi
jle short loc_4a8528
mov ebx, dword ptr [esi + 8]
lea edi, [ebx + 2]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a8500:
movzx eax, word ptr [edi]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4a8556
inc edx
fstp st(0)
add edi, 2
cmp edx, ecx
jl short loc_4a8500
loc_4a8528:
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
jle short loc_4a854f
mov ecx, dword ptr [esp + 014h]
loc_4a8535:
mov edx, dword ptr [esi + 0Ch]
movsx edi, byte ptr [esi + 5]
mov edx, dword ptr [edx + eax*4]
mov edx, dword ptr [edx + edi*4 - 4]
mov dword ptr [ecx + eax*4], edx
movsx edx, byte ptr [esi + 6]
inc eax
cmp eax, edx
jl short loc_4a8535
loc_4a854f:
pop edi
loc_4a8550:
pop esi
pop ebx
pop ecx
ret 8
loc_4a8556:
movzx ecx, word ptr [ebx + edx*2 - 2]
mov dword ptr [esp + 0Ch], ecx
mov cl, byte ptr [esi + 6]
xor eax, eax
test cl, cl
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859aa0]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fxch st(2)
fsub st(0), st(1)
fdivp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
jle short loc_4a854f
mov edi, dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a8590:
mov ecx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ecx + eax*4]
fld dword ptr [ecx + edx*4]
lea ecx, [ecx + edx*4]
fsub dword ptr [ecx - 4]
inc eax
fmul dword ptr [esp + 018h]
fadd dword ptr [ecx - 4]
fstp dword ptr [edi + eax*4 - 4]
movsx ecx, byte ptr [esi + 6]
cmp eax, ecx
jl short loc_4a8590
pop edi
pop esi
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
