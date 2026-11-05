.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern _g_PerlinG:byte
extern fOne:byte
extern unk_858b3c:byte
extern unk_858ce8:byte
extern unk_859aa4:byte
extern unk_875f08:byte
public ?D3DXPerlinNoise@@YGMPBUD3DXVECTOR3@@@Z
.text segment byte public use32 'CODE'
?D3DXPerlinNoise@@YGMPBUD3DXVECTOR3@@@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
fld dword ptr [edi]
fadd dword ptr ds:[unk_859aa4]
fld st(0)
call near ptr __ftol
mov dword ptr [ebp - 4], eax
fisub dword ptr [ebp - 4]
mov esi, 0FFh
and eax, esi
fld dword ptr ds:[fOne]
mov dword ptr [ebp - 010h], eax
fsubr st(0), st(1)
fst dword ptr [ebp - 01Ch]
fld dword ptr [edi + 4]
fadd dword ptr ds:[unk_859aa4]
fld st(0)
call near ptr __ftol
mov dword ptr [ebp - 4], eax
fisub dword ptr [ebp - 4]
and eax, esi
mov ebx, eax
fld dword ptr ds:[fOne]
mov eax, dword ptr [ebp + 8]
fsubr st(0), st(1)
lea edi, [ebx + 1]
and edi, esi
fstp dword ptr [ebp - 8]
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_859aa4]
fld st(0)
call near ptr __ftol
mov edx, dword ptr [ebp - 010h]
mov edx, dword ptr [edx*4 + _g_PerlinG]
mov dword ptr [ebp - 4], eax
fild dword ptr [ebp - 4]
and eax, esi
mov dword ptr [ebp - 4], edx
mov edx, dword ptr [ebp - 010h]
fsubr st(0), st(1)
mov ecx, eax
lea eax, [ecx + 1]
and eax, esi
fst dword ptr [ebp - 0Ch]
inc edx
fstp st(1)
and edx, esi
fld dword ptr ds:[fOne]
mov edx, dword ptr [edx*4 + _g_PerlinG]
mov esi, dword ptr [ebp - 4]
fsubr st(0), st(1)
add esi, ebx
mov esi, dword ptr [esi*4 + _g_PerlinG]
fstp dword ptr [ebp + 8]
add ebx, edx
mov ebx, dword ptr [ebx*4 + _g_PerlinG]
fld st(3)
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [ebp - 010h], ebx
mov ebx, dword ptr [ebp - 4]
add ebx, edi
fsubr dword ptr ds:[unk_858b3c]
mov ebx, dword ptr [ebx*4 + _g_PerlinG]
add edx, edi
mov edi, dword ptr [edx*4 + _g_PerlinG]
fmul st(0), st(4)
lea edx, [esi + ecx*1]
fmul st(0), st(4)
fstp dword ptr [ebp - 4]
fld st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_858b3c]
fmul st(0), st(2)
fmul st(0), st(2)
fstp dword ptr [ebp - 014h]
fld st(0)
lea edx, [edx + edx*2]
lea edx, [edx*4 + unk_875f08]
fmul dword ptr [edx + 8]
fld st(2)
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld st(4)
fmul dword ptr [edx]
mov edx, dword ptr [ebp - 010h]
add edx, ecx
lea edx, [edx + edx*2]
faddp st(1), st(0)
lea edx, [edx*4 + unk_875f08]
fld st(1)
fmul dword ptr [edx + 8]
fld st(3)
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld st(4)
fmul dword ptr [edx]
lea edx, [ebx + ecx*1]
lea edx, [edx + edx*2]
lea edx, [edx*4 + unk_875f08]
faddp st(1), st(0)
add ecx, edi
lea ecx, [ecx + ecx*2]
lea ecx, [ecx*4 + unk_875f08]
fsub st(0), st(1)
add esi, eax
fmul dword ptr [ebp - 4]
fadd st(0), st(1)
fstp st(1)
fld st(1)
fmul dword ptr [edx + 8]
fld dword ptr [ebp - 8]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld st(5)
fmul dword ptr [edx]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 8]
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld st(5)
fmul dword ptr [ecx]
lea ecx, [esi + esi*2]
lea ecx, [ecx*4 + unk_875f08]
faddp st(1), st(0)
fsub st(0), st(1)
fmul dword ptr [ebp - 4]
fadd st(0), st(1)
fsub st(0), st(2)
fmul dword ptr [ebp - 014h]
fadd st(0), st(2)
fstp dword ptr [ebp - 018h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 8]
fmul dword ptr [ecx + 8]
fld st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [ecx]
faddp st(1), st(0)
mov ecx, dword ptr [ebp - 010h]
fld dword ptr [ebp + 8]
add ecx, eax
lea ecx, [ecx + ecx*2]
lea ecx, [ecx*4 + unk_875f08]
fmul dword ptr [ecx + 8]
fld st(2)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [ecx]
lea ecx, [ebx + eax*1]
lea ecx, [ecx + ecx*2]
lea ecx, [ecx*4 + unk_875f08]
faddp st(1), st(0)
add eax, edi
lea eax, [eax + eax*2]
lea eax, [eax*4 + unk_875f08]
fsub st(0), st(1)
pop edi
pop esi
fmul dword ptr [ebp - 4]
fadd st(0), st(1)
fstp dword ptr [ebp - 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 8]
fmul dword ptr [ecx + 8]
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp st(1)
fld dword ptr [ebp + 8]
fmul dword ptr [eax + 8]
fld dword ptr [ebp - 8]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 01Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fsub st(0), st(1)
fmul dword ptr [ebp - 4]
fadd st(0), st(1)
fsub dword ptr [ebp - 010h]
fmul dword ptr [ebp - 014h]
fadd dword ptr [ebp - 010h]
fsub dword ptr [ebp - 018h]
fld dword ptr [ebp - 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_858b3c]
fmul dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 0Ch]
fmulp st(1), st(0)
fadd dword ptr [ebp - 018h]
fmul dword ptr ds:[unk_858ce8]
fstp st(1)
pop ebx
leave
ret 4
.text ends
end
