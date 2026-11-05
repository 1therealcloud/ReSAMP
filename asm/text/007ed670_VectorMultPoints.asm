.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _VectorMultPoints
public loc_7ed68f
public loc_7ed725
.text segment byte public use32 'CODE'
_VectorMultPoints:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, edx
dec esi
js near ptr loc_7ed725
mov ecx, dword ptr [esp + 014h]
push ebx
push edi
lea edi, [esi + 1]
mov esi, dword ptr [esp + 014h]
loc_7ed68f:
fld dword ptr [esi]
fld st(0)
fmul dword ptr [ecx]
fld dword ptr [ecx + 4]
fmul st(0), st(2)
mov ebx, dword ptr [esi + 4]
mov dword ptr [esp + 010h], ebx
mov ebx, dword ptr [esi + 8]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 010h]
fmul dword ptr [esp + 010h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fld dword ptr [ecx + 018h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ebx
fadd dword ptr [esp + 01Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr [esp + 010h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 028h]
fmul dword ptr [esp + 010h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esp + 010h]
fadd st(0), st(2)
fadd dword ptr [ecx + 030h]
fstp dword ptr [edx]
fld dword ptr [ecx + 034h]
fadd dword ptr [esp + 018h]
fstp dword ptr [edx + 4]
fld dword ptr [ecx + 038h]
fadd st(0), st(1)
fstp dword ptr [edx + 8]
fstp st(0)
add esi, 0Ch
add edx, 0Ch
dec edi
fstp st(0)
jne near ptr loc_7ed68f
pop edi
pop ebx
loc_7ed725:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
