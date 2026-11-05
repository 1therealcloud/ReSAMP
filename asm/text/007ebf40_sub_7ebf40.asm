.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern fOne:byte
extern fZero:byte
public sub_7ebf40
public loc_7ebf5f
public loc_7ebf79
public loc_7ebf94
public loc_7ec160
public loc_7ec201
.text segment byte public use32 'CODE'
sub_7ebf40:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
sub esp, 058h
push esi
push edi
fnstsw ax
test ah, 041h
jp short loc_7ebf5f
mov eax, dword ptr [esp + 064h]
mov esi, dword ptr [eax + 4]
jmp short loc_7ebf79
loc_7ebf5f:
fld dword ptr [esp + 06Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
and eax, 0100h
jne short loc_7ebf94
mov ecx, dword ptr [esp + 064h]
mov esi, dword ptr [ecx + 8]
loc_7ebf79:
mov eax, dword ptr [esp + 068h]
cmp eax, esi
je near ptr loc_7ec201
mov ecx, 010h
mov edi, eax
rep movsd
pop edi
pop esi
add esp, 058h
ret
loc_7ebf94:
mov eax, dword ptr [esp + 064h]
xor edx, edx
push ebx
cmp dword ptr [eax + 01Ch], edx
je near ptr loc_7ec160
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 02Ch]
fld dword ptr [edx + 010h]
fsub dword ptr [ecx + 010h]
fstp dword ptr [esp + 034h]
fld dword ptr [edx + 014h]
fsub dword ptr [ecx + 014h]
fstp dword ptr [esp + 038h]
fld dword ptr [edx + 018h]
fsub dword ptr [ecx + 018h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [edx + 020h]
fsub dword ptr [ecx + 020h]
fstp dword ptr [esp + 044h]
fld dword ptr [edx + 024h]
fsub dword ptr [ecx + 024h]
fstp dword ptr [esp + 048h]
fld dword ptr [edx + 028h]
fsub dword ptr [ecx + 028h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [edx + 030h]
fsub dword ptr [ecx + 030h]
fstp dword ptr [esp + 054h]
fld dword ptr [edx + 034h]
fsub dword ptr [ecx + 034h]
fstp dword ptr [esp + 058h]
fld dword ptr [edx + 038h]
fsub dword ptr [ecx + 038h]
fstp dword ptr [esp + 05Ch]
fxch st(1)
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 024h]
fmul dword ptr [esp + 070h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 070h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 070h]
mov ebx, dword ptr [esp + 06Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 070h]
lea esi, [ebx + 010h]
lea edi, [ebx + 020h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 070h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [ecx]
fadd dword ptr [esp + 024h]
fstp dword ptr [ebx]
mov edx, dword ptr [eax + 4]
fld dword ptr [edx + 4]
fadd st(0), st(2)
fstp dword ptr [ebx + 4]
mov ecx, dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fadd st(0), st(1)
fstp dword ptr [ebx + 8]
mov edx, dword ptr [eax + 4]
fstp st(0)
fstp st(0)
fld dword ptr [edx + 010h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esi]
mov ecx, dword ptr [eax + 4]
fld dword ptr [ecx + 014h]
fadd dword ptr [esp + 038h]
fstp dword ptr [ebx + 014h]
mov edx, dword ptr [eax + 4]
fld dword ptr [edx + 018h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [ebx + 018h]
mov ecx, dword ptr [eax + 4]
fld dword ptr [ecx + 020h]
fadd dword ptr [esp + 044h]
fstp dword ptr [edi]
mov edx, dword ptr [eax + 4]
push ebx
push ebx
fld dword ptr [edx + 024h]
fadd dword ptr [esp + 050h]
fstp dword ptr [ebx + 024h]
mov ecx, dword ptr [eax + 4]
fld dword ptr [ecx + 028h]
fadd dword ptr [esp + 054h]
fstp dword ptr [ebx + 028h]
mov edx, dword ptr [eax + 4]
fld dword ptr [edx + 030h]
fadd dword ptr [esp + 05Ch]
fstp dword ptr [ebx + 030h]
mov ecx, dword ptr [eax + 4]
fld dword ptr [ecx + 034h]
fadd dword ptr [esp + 060h]
fstp dword ptr [ebx + 034h]
mov edx, dword ptr [eax + 4]
fld dword ptr [edx + 038h]
fadd dword ptr [esp + 064h]
fstp dword ptr [ebx + 038h]
call near ptr _RwV3dNormalize
push esi
push esi
fstp st(0)
call near ptr _RwV3dNormalize
push edi
push edi
fstp st(0)
call near ptr _RwV3dNormalize
add esp, 018h
mov eax, ebx
fstp st(0)
pop ebx
pop edi
pop esi
add esp, 058h
ret
loc_7ec160:
mov esi, dword ptr [eax + 4]
mov ebx, dword ptr [esp + 06Ch]
push 2
add eax, 0Ch
lea ecx, [esi + 030h]
mov edi, dword ptr [esi + 030h]
mov dword ptr [esp + 010h], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [eax - 4]
add ecx, 030h
mov edi, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 020h], edi
mov edi, ebx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 024h], ecx
mov ecx, 010h
rep movsd
mov dword ptr [ebx + 030h], edx
mov dword ptr [ebx + 034h], edx
mov dword ptr [ebx + 038h], edx
push ecx
fld dword ptr [eax + 0Ch]
fmul dword ptr [esp + 078h]
fstp dword ptr [esp]
push eax
push ebx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
add esp, 010h
mov eax, ebx
fmul dword ptr [esp + 070h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [ebx + 030h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fmul dword ptr [esp + 070h]
fadd dword ptr [esp + 010h]
fstp dword ptr [ebx + 034h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 070h]
fadd dword ptr [esp + 014h]
fstp dword ptr [ebx + 038h]
pop ebx
loc_7ec201:
pop edi
pop esi
add esp, 058h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
