.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9SkinGenericMatrixBlend2Weights
public loc_7ca439
public loc_7ca522
public loc_7ca5b6
public loc_7ca68e
public loc_7ca691
public loc_7ca6ad
.text segment byte public use32 'CODE'
__rpD3D9SkinGenericMatrixBlend2Weights:
sub esp, 01Ch
mov ecx, dword ptr [esp + 020h]
xor eax, eax
test ecx, ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jle near ptr loc_7ca6ad
mov edx, dword ptr [esp + 030h]
push ebx
push ebp
mov ebp, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 040h]
push edi
mov edi, dword ptr [esp + 04Ch]
loc_7ca439:
mov ecx, dword ptr [esp + 038h]
mov ebx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [ecx + eax*4]
mov eax, ecx
and eax, 0FFh
shl eax, 6
add eax, ebx
xor ebx, ebx
mov bl, ch
mov ecx, dword ptr [esp + 03Ch]
fld dword ptr [eax]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [eax + 8]
shl ebx, 6
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [eax + 4]
add ecx, ebx
mov ebx, dword ptr [ebp]
cmp ebx, 03F800000h
faddp st(1), st(0)
fadd dword ptr [eax + 0Ch]
jl near ptr loc_7ca522
fstp dword ptr [edx]
fld dword ptr [eax + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [eax + 018h]
mov ebx, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 048h]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [eax + 014h]
add esi, 0Ch
faddp st(1), st(0)
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edx + 4]
fld dword ptr [eax + 024h]
fmul dword ptr [esi - 8]
fld dword ptr [esi - 0Ch]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [esi - 4]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fadd dword ptr [eax + 02Ch]
fstp dword ptr [edx + 8]
add edx, ebx
test ecx, ecx
je near ptr loc_7ca691
fld dword ptr [eax + 8]
fmul dword ptr [edi + 8]
fld dword ptr [eax]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [edi + 8]
fmul dword ptr [eax + 018h]
fld dword ptr [eax + 010h]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 028h]
fmul dword ptr [edi + 8]
fld dword ptr [eax + 024h]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fld dword ptr [edi]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fstp dword ptr [ecx + 8]
add ecx, ebx
mov dword ptr [esp + 048h], ecx
jmp near ptr loc_7ca68e
loc_7ca522:
fmul dword ptr [ebp]
fld dword ptr [eax + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [eax + 018h]
test edi, edi
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fadd dword ptr [eax + 01Ch]
fmul dword ptr [ebp]
fld dword ptr [eax + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [esi]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fadd dword ptr [eax + 02Ch]
fmul dword ptr [ebp]
fstp dword ptr [esp + 028h]
je short loc_7ca5b6
fld dword ptr [eax + 8]
fmul dword ptr [edi + 8]
fld dword ptr [eax]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fmul dword ptr [ebp]
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 8]
fmul dword ptr [eax + 018h]
fld dword ptr [eax + 010h]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fmul dword ptr [ebp]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 028h]
fmul dword ptr [edi + 8]
fld dword ptr [eax + 024h]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fld dword ptr [edi]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fmul dword ptr [ebp]
fstp dword ptr [esp + 01Ch]
loc_7ca5b6:
fld dword ptr [ecx + 4]
fmul dword ptr [esi + 4]
fld dword ptr [ecx]
fmul dword ptr [esi]
mov ebx, dword ptr [esp + 050h]
add esi, 0Ch
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [esi - 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
fmul dword ptr [ebp + 4]
fadd st(0), st(2)
fstp dword ptr [edx]
fld dword ptr [ecx + 014h]
fmul dword ptr [esi - 8]
fld dword ptr [ecx + 018h]
fmul dword ptr [esi - 4]
faddp st(1), st(0)
fld dword ptr [esi - 0Ch]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fmul dword ptr [ebp + 4]
fadd st(0), st(1)
fstp dword ptr [edx + 4]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esi - 0Ch]
fld dword ptr [esi - 4]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fld dword ptr [esi - 8]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fmul dword ptr [ebp + 4]
fadd dword ptr [esp + 028h]
fstp dword ptr [edx + 8]
add edx, ebx
test edi, edi
je short loc_7ca691
fld dword ptr [ecx + 4]
fmul dword ptr [edi + 4]
fld dword ptr [ecx]
fmul dword ptr [edi]
mov eax, dword ptr [esp + 048h]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fmul dword ptr [ebp + 4]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax]
fld dword ptr [ecx + 014h]
fmul dword ptr [edi + 4]
fld dword ptr [ecx + 010h]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [ecx + 018h]
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fmul dword ptr [ebp + 4]
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + 4]
fld dword ptr [edi + 8]
fmul dword ptr [ecx + 028h]
fld dword ptr [ecx + 020h]
fmul dword ptr [edi]
faddp st(1), st(0)
fld dword ptr [edi + 4]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fmul dword ptr [ebp + 4]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [eax + 8]
add eax, ebx
mov dword ptr [esp + 048h], eax
loc_7ca68e:
add edi, 0Ch
loc_7ca691:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 030h]
inc eax
add ebp, 010h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_7ca439
pop edi
pop esi
pop ebp
pop ebx
loc_7ca6ad:
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
