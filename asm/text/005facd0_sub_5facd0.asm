.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c848:byte
public sub_5facd0
public loc_5facf7
public loc_5fad03
public loc_5fad06
public loc_5fad45
public loc_5fad5d
public loc_5fad69
public loc_5fad6c
public loc_5fada7
public loc_5fadbf
public loc_5fadcb
public loc_5fadce
public loc_5fae09
public loc_5fae21
public loc_5fae2d
public loc_5fae30
public loc_5fae6b
public loc_5fae83
public loc_5fae8f
public loc_5fae92
public loc_5faecd
public loc_5faee5
public loc_5faef1
public loc_5faef4
public loc_5faf2f
public loc_5faf47
public loc_5faf53
public loc_5faf56
public loc_5faf91
public loc_5fafa9
public loc_5fafb5
public loc_5fafb8
public loc_5faff3
public loc_5fb005
.text segment byte public use32 'CODE'
sub_5facd0:
mov edx, dword ptr [ecx + 0Ch]
fld dword ptr ds:[unk_86c848]
push ebx
push esi
xor ebx, ebx
test edx, edx
push edi
mov edi, dword ptr [esp + 010h]
je short loc_5fad45
cmp edx, edi
je short loc_5fad45
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5facf7
lea esi, [edx + 4]
loc_5facf7:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fad03
add eax, 030h
jmp short loc_5fad06
loc_5fad03:
lea eax, [edi + 4]
loc_5fad06:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_86c848]
fnstsw ax
test ah, 5
jp short loc_5fad45
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5fad45:
mov edx, dword ptr [ecx + 010h]
test edx, edx
je short loc_5fada7
cmp edx, edi
je short loc_5fada7
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5fad5d
lea esi, [edx + 4]
loc_5fad5d:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fad69
add eax, 030h
jmp short loc_5fad6c
loc_5fad69:
lea eax, [edi + 4]
loc_5fad6c:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5fada7
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5fada7:
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_5fae09
cmp edx, edi
je short loc_5fae09
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5fadbf
lea esi, [edx + 4]
loc_5fadbf:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fadcb
add eax, 030h
jmp short loc_5fadce
loc_5fadcb:
lea eax, [edi + 4]
loc_5fadce:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5fae09
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5fae09:
mov edx, dword ptr [ecx + 018h]
test edx, edx
je short loc_5fae6b
cmp edx, edi
je short loc_5fae6b
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5fae21
lea esi, [edx + 4]
loc_5fae21:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fae2d
add eax, 030h
jmp short loc_5fae30
loc_5fae2d:
lea eax, [edi + 4]
loc_5fae30:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5fae6b
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5fae6b:
mov edx, dword ptr [ecx + 01Ch]
test edx, edx
je short loc_5faecd
cmp edx, edi
je short loc_5faecd
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5fae83
lea esi, [edx + 4]
loc_5fae83:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fae8f
add eax, 030h
jmp short loc_5fae92
loc_5fae8f:
lea eax, [edi + 4]
loc_5fae92:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5faecd
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5faecd:
mov edx, dword ptr [ecx + 020h]
test edx, edx
je short loc_5faf2f
cmp edx, edi
je short loc_5faf2f
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5faee5
lea esi, [edx + 4]
loc_5faee5:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5faef1
add eax, 030h
jmp short loc_5faef4
loc_5faef1:
lea eax, [edi + 4]
loc_5faef4:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5faf2f
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5faf2f:
mov edx, dword ptr [ecx + 024h]
test edx, edx
je short loc_5faf91
cmp edx, edi
je short loc_5faf91
mov eax, dword ptr [edx + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_5faf47
lea esi, [edx + 4]
loc_5faf47:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5faf53
add eax, 030h
jmp short loc_5faf56
loc_5faf53:
lea eax, [edi + 4]
loc_5faf56:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5faf91
fstp st(0)
mov ebx, edx
fld dword ptr [esp + 010h]
loc_5faf91:
mov ecx, dword ptr [ecx + 028h]
test ecx, ecx
je short loc_5faff3
cmp ecx, edi
je short loc_5faff3
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_5fafa9
lea edx, [ecx + 4]
loc_5fafa9:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5fafb5
add eax, 030h
jmp short loc_5fafb8
loc_5fafb5:
lea eax, [edi + 4]
loc_5fafb8:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5faff3
fstp st(0)
mov ebx, ecx
fld dword ptr [esp + 010h]
loc_5faff3:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_5fb005
pop edi
fstp dword ptr [eax]
pop esi
mov eax, ebx
pop ebx
ret 8
loc_5fb005:
pop edi
fstp st(0)
pop esi
mov eax, ebx
pop ebx
ret 8
db 090h
.text ends
end
