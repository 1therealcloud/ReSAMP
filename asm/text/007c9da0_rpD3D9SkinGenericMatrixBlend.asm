.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9SkinGenericMatrixBlend
public loc_7c9dcc
public loc_7c9ead
public loc_7c9f41
public loc_7ca015
public loc_7ca0ee
public loc_7ca1ce
public loc_7ca211
public loc_7ca214
public loc_7ca230
.text segment byte public use32 'CODE'
__rpD3D9SkinGenericMatrixBlend:
sub esp, 01Ch
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
test eax, eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
jle near ptr loc_7ca230
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
mov ebp, dword ptr [esp + 040h]
push esi
mov esi, dword ptr [esp + 040h]
push edi
lea edi, [eax + 8]
mov eax, dword ptr [esp + 04Ch]
loc_7c9dcc:
mov edx, dword ptr [esp + 038h]
mov ebx, dword ptr [esp + 03Ch]
mov edx, dword ptr [edx + ecx*4]
mov ecx, edx
mov dword ptr [esp + 034h], edx
and ecx, 0FFh
shl ecx, 6
add ecx, ebx
cmp dword ptr [edi - 8], 03F800000h
fld dword ptr [ecx]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
jl near ptr loc_7c9ead
mov edx, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 050h]
add esi, 0Ch
fstp dword ptr [edx]
fld dword ptr [ecx + 010h]
fmul dword ptr [esi - 0Ch]
fld dword ptr [esi - 4]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esi - 8]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fstp dword ptr [edx + 4]
fld dword ptr [ecx + 024h]
fmul dword ptr [esi - 8]
fld dword ptr [esi - 0Ch]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [esi - 4]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fstp dword ptr [edx + 8]
add edx, ebx
test ebp, ebp
mov dword ptr [esp + 040h], edx
je near ptr loc_7ca214
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [ebp]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [ebp + 4]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 024h]
fld dword ptr [eax]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fstp dword ptr [ebp + 8]
add ebp, ebx
jmp near ptr loc_7ca211
loc_7c9ead:
fmul dword ptr [edi - 8]
fld dword ptr [ecx + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 018h]
test eax, eax
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fmul dword ptr [edi - 8]
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [esi]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fmul dword ptr [edi - 8]
fstp dword ptr [esp + 028h]
je short loc_7c9f41
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fmul dword ptr [edi - 8]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [edi - 8]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 024h]
fld dword ptr [eax]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fmul dword ptr [edi - 8]
fstp dword ptr [esp + 01Ch]
loc_7c9f41:
xor ecx, ecx
mov cl, dh
shl ecx, 6
add ecx, ebx
test eax, eax
fld dword ptr [ecx]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
fmul dword ptr [edi - 4]
fadd st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fmul dword ptr [edi - 4]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [esi]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fmul dword ptr [edi - 4]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
je short loc_7ca015
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fmul dword ptr [edi - 4]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [edi - 4]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 024h]
fld dword ptr [eax]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fmul dword ptr [edi - 4]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
loc_7ca015:
cmp dword ptr [edi], 0
jle near ptr loc_7ca1ce
xor ecx, ecx
mov cl, byte ptr [esp + 036h]
shl ecx, 6
add ecx, ebx
test eax, eax
fld dword ptr [ecx]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
fmul dword ptr [edi]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fmul dword ptr [edi]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [esi]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fmul dword ptr [edi]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
je short loc_7ca0ee
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fmul dword ptr [edi]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [edi]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 024h]
fld dword ptr [eax]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fmul dword ptr [edi]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
loc_7ca0ee:
mov ecx, dword ptr [edi + 4]
test ecx, ecx
jle near ptr loc_7ca1ce
shr edx, 018h
shl edx, 6
add edx, ebx
mov ecx, edx
test eax, eax
fld dword ptr [ecx]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 010h]
fmul dword ptr [esi]
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fadd dword ptr [ecx + 01Ch]
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [esi]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fadd dword ptr [ecx + 02Ch]
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
je short loc_7ca1ce
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 024h]
fld dword ptr [eax]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fmul dword ptr [edi + 4]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
loc_7ca1ce:
mov ecx, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 020h]
mov edx, ecx
add esi, 0Ch
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edx + 8], ebx
mov edx, dword ptr [esp + 050h]
add ecx, edx
test ebp, ebp
mov dword ptr [esp + 040h], ecx
je short loc_7ca214
mov ebx, dword ptr [esp + 014h]
mov ecx, ebp
add ebp, edx
mov dword ptr [ecx], ebx
mov ebx, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], ebx
loc_7ca211:
add eax, 0Ch
loc_7ca214:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 030h]
inc ecx
add edi, 010h
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
jl near ptr loc_7c9dcc
pop edi
pop esi
pop ebp
pop ebx
loc_7ca230:
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
