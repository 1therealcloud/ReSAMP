.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9SkinGenericMatrixBlend1Matrix
public loc_7ca350
public loc_7ca3f5
.text segment byte public use32 'CODE'
__rpD3D9SkinGenericMatrixBlend1Matrix:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 01Ch]
loc_7ca350:
fld dword ptr [eax]
fmul dword ptr [ecx]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 8]
add ecx, 0Ch
faddp st(1), st(0)
fld dword ptr [ecx - 8]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 0Ch]
fstp dword ptr [edi]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx - 0Ch]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx - 4]
faddp st(1), st(0)
fld dword ptr [ecx - 8]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edi + 4]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx - 8]
fld dword ptr [eax + 020h]
fmul dword ptr [ecx - 0Ch]
faddp st(1), st(0)
fld dword ptr [ecx - 4]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fadd dword ptr [eax + 02Ch]
fstp dword ptr [edi + 8]
add edi, ebx
test esi, esi
je short loc_7ca3f5
fld dword ptr [edx + 4]
fmul dword ptr [eax + 4]
fld dword ptr [eax]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [eax + 018h]
fmul dword ptr [edx + 8]
fld dword ptr [edx + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [eax + 024h]
fmul dword ptr [edx + 4]
fld dword ptr [eax + 020h]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
add esi, ebx
add edx, 0Ch
loc_7ca3f5:
dec ebp
jne near ptr loc_7ca350
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
