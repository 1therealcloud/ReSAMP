.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9SkinGenericMatrixBlend1Weight
public loc_7ca258
public loc_7ca315
.text segment byte public use32 'CODE'
__rpD3D9SkinGenericMatrixBlend1Weight:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov edi, dword ptr [esp + 028h]
loc_7ca258:
mov eax, dword ptr [ebx]
mov ebp, dword ptr [esp + 01Ch]
fld dword ptr [ecx + 8]
and eax, 0FFh
add ebx, 4
shl eax, 6
add eax, ebp
mov ebp, dword ptr [esp + 030h]
add ecx, 0Ch
fmul dword ptr [eax + 8]
fld dword ptr [ecx - 8]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx - 0Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [eax + 0Ch]
fstp dword ptr [edx]
fld dword ptr [ecx - 8]
fmul dword ptr [eax + 014h]
fld dword ptr [ecx - 0Ch]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [ecx - 4]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edx + 4]
fld dword ptr [ecx - 4]
fmul dword ptr [eax + 028h]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx - 8]
faddp st(1), st(0)
fld dword ptr [ecx - 0Ch]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fadd dword ptr [eax + 02Ch]
fstp dword ptr [edx + 8]
add edx, ebp
test edi, edi
je short loc_7ca315
fld dword ptr [esi + 4]
fmul dword ptr [eax + 4]
fld dword ptr [eax]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fstp dword ptr [edi]
fld dword ptr [esi + 4]
fmul dword ptr [eax + 014h]
fld dword ptr [esi]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fstp dword ptr [edi + 4]
fld dword ptr [eax + 020h]
fmul dword ptr [esi]
fld dword ptr [eax + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fstp dword ptr [edi + 8]
add edi, ebp
add esi, 0Ch
loc_7ca315:
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_7ca258
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
