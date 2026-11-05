.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_863a3c:byte
public sub_5f2c10
public loc_5f2c30
public loc_5f2c3e
public loc_5f2c53
public loc_5f2d9f
public loc_5f2dff
public loc_5f2e4e
public loc_5f2e9d
public loc_5f2eed
public loc_5f2eef
.text segment byte public use32 'CODE'
sub_5f2c10:
fld dword ptr ds:[unk_863a3c]
mov edx, dword ptr [esp + 4]
sub esp, 020h
push ebx
push ebp
mov ebp, dword ptr [esp + 034h]
push esi
push edi
mov edi, dword ptr [esp + 038h]
xor bl, bl
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f2c30:
mov eax, esi
and eax, 080000003h
jns short loc_5f2c3e
dec eax
or eax, 0FFFFFFFCh
inc eax
loc_5f2c3e:
lea eax, [eax + eax*2]
inc esi
lea ecx, [edi + eax*4]
mov eax, esi
and eax, 080000003h
jns short loc_5f2c53
dec eax
or eax, 0FFFFFFFCh
inc eax
loc_5f2c53:
lea eax, [eax + eax*2]
fld dword ptr [edi + eax*4]
lea eax, [edi + eax*4]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fst dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_5f2d9f
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp near ptr loc_5f2d9f
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], eax
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 010h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 020h], eax
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 020h]
fxch st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 018h]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 020h]
fld dword ptr [edx]
fsub dword ptr [esp + 018h]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [edx + 8]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5f2d9f
mov eax, dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 014h]
mov ecx, ebp
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], eax
mov bl, 1
loc_5f2d9f:
cmp esi, 4
jl near ptr loc_5f2c30
test bl, bl
jne near ptr loc_5f2eed
fld dword ptr [edi]
fsub dword ptr [edx]
fld dword ptr [edi + 4]
fsub dword ptr [edx + 4]
fld dword ptr [edi + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5f2dff
mov ecx, edi
fstp st(0)
mov esi, dword ptr [ecx]
fld dword ptr [esp + 010h]
mov eax, ebp
mov dword ptr [eax], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [eax + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov bl, 1
loc_5f2dff:
fld dword ptr [edi + 0Ch]
fsub dword ptr [edx]
fld dword ptr [edi + 010h]
fsub dword ptr [edx + 4]
fld dword ptr [edi + 014h]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5f2e4e
mov ecx, dword ptr [edi + 0Ch]
fstp st(0)
fld dword ptr [esp + 010h]
mov eax, ebp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 010h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edi + 014h]
mov dword ptr [eax + 8], ecx
mov bl, 1
loc_5f2e4e:
fld dword ptr [edi + 018h]
fsub dword ptr [edx]
fld dword ptr [edi + 01Ch]
fsub dword ptr [edx + 4]
fld dword ptr [edi + 020h]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5f2e9d
mov ecx, dword ptr [edi + 018h]
fstp st(0)
fld dword ptr [esp + 010h]
mov eax, ebp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edi + 020h]
mov dword ptr [eax + 8], ecx
mov bl, 1
loc_5f2e9d:
fld dword ptr [edi + 024h]
lea ecx, [edi + 024h]
fsub dword ptr [edx]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_5f2eef
mov edx, dword ptr [ecx]
mov dword ptr [ebp], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [ebp + 4], eax
mov ecx, dword ptr [ecx + 8]
pop edi
pop esi
mov dword ptr [ebp + 8], ecx
pop ebp
mov al, 1
pop ebx
add esp, 020h
ret
loc_5f2eed:
fstp st(0)
loc_5f2eef:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
