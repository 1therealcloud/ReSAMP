.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4aa030
public loc_4aa074
public loc_4aa080
public loc_4aa0c2
.text segment byte public use32 'CODE'
sub_4aa030:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [ecx + 4]
fsubr dword ptr [edx + 4]
fld dword ptr [ecx + 8]
fsubr dword ptr [edx + 8]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [edx + 0Ch]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_4aa074
xor eax, eax
ret 4
loc_4aa074:
push ebx
push esi
push edi
mov edi, dword ptr [edx + 010h]
xor ebx, ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4aa080:
mov esi, edi
and esi, 3
mov eax, esi
shl eax, 4
fld dword ptr [eax + ecx*1 + 018h]
lea eax, [eax + ecx*1 + 014h]
fmul dword ptr [edx + 4]
fld dword ptr [eax]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fsub dword ptr [eax + 0Ch]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4aa0c2
inc ebx
inc edi
cmp ebx, 4
jl short loc_4aa080
pop edi
pop esi
mov eax, 1
pop ebx
ret 4
loc_4aa0c2:
pop edi
mov dword ptr [edx + 010h], esi
pop esi
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
