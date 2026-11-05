.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _VectorMultVectors
public loc_7ed7ef
public loc_7ed871
.text segment byte public use32 'CODE'
_VectorMultVectors:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, edx
dec esi
js near ptr loc_7ed871
mov ecx, dword ptr [esp + 014h]
push ebx
push edi
lea edi, [esi + 1]
mov esi, dword ptr [esp + 014h]
loc_7ed7ef:
fld dword ptr [esi]
fld st(0)
fmul dword ptr [ecx]
fld dword ptr [ecx + 4]
fmul st(0), st(2)
mov ebx, dword ptr [esi + 4]
add esi, 0Ch
mov dword ptr [esp + 010h], ebx
mov ebx, dword ptr [esi - 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 8]
fmul st(0), st(2)
add edx, 0Ch
dec edi
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 010h]
fmul dword ptr [esp + 010h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [ecx + 018h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ebx
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 020h]
fmul dword ptr [esp + 010h]
fadd st(0), st(2)
fstp dword ptr [edx - 0Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [edx - 8]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 028h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fstp dword ptr [edx - 4]
jne short loc_7ed7ef
pop edi
pop ebx
loc_7ed871:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
