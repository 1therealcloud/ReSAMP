.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_68c3c0
public loc_68c3fd
public loc_68c409
public loc_68c40c
public loc_68c436
public loc_68c469
public loc_68c475
public loc_68c478
public loc_68c4ba
public loc_68c4bc
public loc_68c4eb
public loc_68c4f7
public loc_68c4fa
public loc_68c53c
public loc_68c53e
public loc_68c56d
public loc_68c579
public loc_68c57c
public loc_68c5be
public loc_68c5c0
public loc_68c5ef
public loc_68c5fb
public loc_68c5fe
public loc_68c640
public loc_68c642
public loc_68c672
public loc_68c67e
public loc_68c681
public loc_68c6c3
public loc_68c6cc
.text segment byte public use32 'CODE'
sub_68c3c0:
push ecx
mov al, byte ptr [esp + 0Ch]
push ebp
push esi
xor ebp, ebp
test al, al
push edi
mov edi, dword ptr [esp + 014h]
mov dword ptr [esp + 0Ch], ebp
jne short loc_68c436
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_68c436
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c436
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68c3fd
lea esi, [edi + 4]
loc_68c3fd:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c409
add eax, 030h
jmp short loc_68c40c
loc_68c409:
lea eax, [edx + 4]
loc_68c40c:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
loc_68c436:
push ebx
mov ebx, dword ptr [ecx + 010h]
mov edx, dword ptr [ebx + 07ACh]
test edx, edx
je short loc_68c4bc
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c4bc
cmp edx, dword ptr [ecx + 0Ch]
je short loc_68c4bc
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68c469
lea esi, [edi + 4]
loc_68c469:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c475
add eax, 030h
jmp short loc_68c478
loc_68c475:
lea eax, [edx + 4]
loc_68c478:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_68c4ba
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_68c4bc
loc_68c4ba:
mov ebp, edx
loc_68c4bc:
mov edx, dword ptr [ebx + 07B0h]
test edx, edx
je short loc_68c53e
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c53e
cmp edx, dword ptr [ecx + 0Ch]
je short loc_68c53e
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68c4eb
lea esi, [edi + 4]
loc_68c4eb:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c4f7
add eax, 030h
jmp short loc_68c4fa
loc_68c4f7:
lea eax, [edx + 4]
loc_68c4fa:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_68c53c
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_68c53e
loc_68c53c:
mov ebp, edx
loc_68c53e:
mov edx, dword ptr [ebx + 07B4h]
test edx, edx
je short loc_68c5c0
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c5c0
cmp edx, dword ptr [ecx + 0Ch]
je short loc_68c5c0
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68c56d
lea esi, [edi + 4]
loc_68c56d:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c579
add eax, 030h
jmp short loc_68c57c
loc_68c579:
lea eax, [edx + 4]
loc_68c57c:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_68c5be
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_68c5c0
loc_68c5be:
mov ebp, edx
loc_68c5c0:
mov edx, dword ptr [ebx + 07B8h]
test edx, edx
je short loc_68c642
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c642
cmp edx, dword ptr [ecx + 0Ch]
je short loc_68c642
mov eax, dword ptr [edi + 014h]
test eax, eax
lea esi, [eax + 030h]
jne short loc_68c5ef
lea esi, [edi + 4]
loc_68c5ef:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c5fb
add eax, 030h
jmp short loc_68c5fe
loc_68c5fb:
lea eax, [edx + 4]
loc_68c5fe:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_68c640
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_68c642
loc_68c640:
mov ebp, edx
loc_68c642:
mov edx, dword ptr [ebx + 07BCh]
test edx, edx
pop ebx
je short loc_68c6cc
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_68c6cc
cmp edx, dword ptr [ecx + 0Ch]
je short loc_68c6cc
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68c672
lea ecx, [edi + 4]
loc_68c672:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68c67e
add eax, 030h
jmp short loc_68c681
loc_68c67e:
lea eax, [edx + 4]
loc_68c681:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 0Ch]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_68c6c3
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_68c6cc
loc_68c6c3:
pop edi
pop esi
mov eax, edx
pop ebp
pop ecx
ret 8
loc_68c6cc:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
