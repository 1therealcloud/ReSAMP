.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fOne:byte
extern fZero:byte
extern unk_86fcc8:byte
public sub_66f6c0
public loc_66f6f2
public loc_66f706
public loc_66f709
public loc_66f729
public loc_66f73d
public loc_66f740
public loc_66f760
public loc_66f773
public loc_66f776
public loc_66f796
public loc_66f7aa
public loc_66f7ad
public loc_66f7cd
public loc_66f7e1
public loc_66f7e4
public loc_66f804
public loc_66f818
public loc_66f81b
public loc_66f83b
public loc_66f84f
public loc_66f852
public loc_66f872
public loc_66f886
public loc_66f889
public loc_66f8a9
public loc_66f8f0
public loc_66f903
public loc_66f906
public loc_66f964
public loc_66f977
public loc_66f97a
public loc_66f9d8
public loc_66f9ea
public loc_66f9ed
public loc_66fa4b
public loc_66fa5e
public loc_66fa61
public loc_66fabf
public loc_66fad2
public loc_66fad5
public loc_66fb33
public loc_66fb46
public loc_66fb49
public loc_66fba7
public loc_66fbba
public loc_66fbbd
public loc_66fc1b
public loc_66fc2e
public loc_66fc31
public loc_66fc8f
.text segment byte public use32 'CODE'
sub_66f6c0:
sub esp, 01Ch
push ebx
push esi
push edi
mov edi, dword ptr [esp + 030h]
xor edx, edx
add edi, 8
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 0Ch], edx
mov esi, edi
mov ebx, 2
loc_66f6f2:
mov eax, dword ptr [esi - 8]
test eax, eax
je short loc_66f729
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f706
lea eax, [ecx + 030h]
jmp short loc_66f709
loc_66f706:
add eax, 4
loc_66f709:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f729:
mov eax, dword ptr [esi - 4]
test eax, eax
je short loc_66f760
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f73d
lea eax, [ecx + 030h]
jmp short loc_66f740
loc_66f73d:
add eax, 4
loc_66f740:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f760:
mov eax, dword ptr [esi]
test eax, eax
je short loc_66f796
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f773
lea eax, [ecx + 030h]
jmp short loc_66f776
loc_66f773:
add eax, 4
loc_66f776:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f796:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_66f7cd
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f7aa
lea eax, [ecx + 030h]
jmp short loc_66f7ad
loc_66f7aa:
add eax, 4
loc_66f7ad:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f7cd:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_66f804
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f7e1
lea eax, [ecx + 030h]
jmp short loc_66f7e4
loc_66f7e1:
add eax, 4
loc_66f7e4:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f804:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_66f83b
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f818
lea eax, [ecx + 030h]
jmp short loc_66f81b
loc_66f818:
add eax, 4
loc_66f81b:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f83b:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_66f872
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f84f
lea eax, [ecx + 030h]
jmp short loc_66f852
loc_66f84f:
add eax, 4
loc_66f852:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f872:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_66f8a9
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66f886
lea eax, [ecx + 030h]
jmp short loc_66f889
loc_66f886:
add eax, 4
loc_66f889:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66f8a9:
add esi, 020h
dec ebx
jne near ptr loc_66f6f2
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 018h], 0
mov edx, edi
mov esi, 2
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr ds:[fZero]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_66f8f0:
mov eax, dword ptr [edx - 8]
test eax, eax
je short loc_66f964
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66f903
add ecx, 030h
jmp short loc_66f906
loc_66f903:
lea ecx, [eax + 4]
loc_66f906:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66f964
fstp st(0)
fld dword ptr [esp + 030h]
loc_66f964:
mov eax, dword ptr [edx - 4]
test eax, eax
je short loc_66f9d8
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66f977
add ecx, 030h
jmp short loc_66f97a
loc_66f977:
lea ecx, [eax + 4]
loc_66f97a:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66f9d8
fstp st(0)
fld dword ptr [esp + 030h]
loc_66f9d8:
mov eax, dword ptr [edx]
test eax, eax
je short loc_66fa4b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66f9ea
add ecx, 030h
jmp short loc_66f9ed
loc_66f9ea:
lea ecx, [eax + 4]
loc_66f9ed:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fa4b
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fa4b:
mov eax, dword ptr [edx + 4]
test eax, eax
je short loc_66fabf
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66fa5e
add ecx, 030h
jmp short loc_66fa61
loc_66fa5e:
lea ecx, [eax + 4]
loc_66fa61:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fabf
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fabf:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_66fb33
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66fad2
add ecx, 030h
jmp short loc_66fad5
loc_66fad2:
lea ecx, [eax + 4]
loc_66fad5:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fb33
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fb33:
mov eax, dword ptr [edx + 0Ch]
test eax, eax
je short loc_66fba7
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66fb46
add ecx, 030h
jmp short loc_66fb49
loc_66fb46:
lea ecx, [eax + 4]
loc_66fb49:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fba7
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fba7:
mov eax, dword ptr [edx + 010h]
test eax, eax
je short loc_66fc1b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66fbba
add ecx, 030h
jmp short loc_66fbbd
loc_66fbba:
lea ecx, [eax + 4]
loc_66fbbd:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fc1b
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fc1b:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_66fc8f
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66fc2e
add ecx, 030h
jmp short loc_66fc31
loc_66fc2e:
lea ecx, [eax + 4]
loc_66fc31:
mov edi, dword ptr [ecx]
movsx eax, word ptr [eax + 022h]
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fst dword ptr [esp + 030h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66fc8f
fstp st(0)
fld dword ptr [esp + 030h]
loc_66fc8f:
add edx, 020h
dec esi
jne near ptr loc_66f8f0
fsqrt
push 0FFh
push 0
push 0
lea ecx, [esp + 01Ch]
push ecx
push ecx
mov ecx, dword ptr [esp + 040h]
fadd dword ptr ds:[unk_86fcc8]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
pop edi
pop esi
pop ebx
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
