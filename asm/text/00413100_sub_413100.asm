.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_411ec0:near
extern unk_9655d0:byte
public sub_413100
public loc_4131c5
public loc_4131cb
public loc_413202
public loc_4132fa
public loc_4132fe
public loc_41330a
public loc_413400
public loc_413404
public loc_4134f8
public loc_4134fc
public loc_4135f0
public loc_4135f4
public loc_4136e8
public loc_4136ec
public loc_4137e0
public loc_4137e4
public loc_4138a0
public loc_4138b6
.text segment byte public use32 'CODE'
sub_413100:
mov ecx, dword ptr [esp + 4]
fld dword ptr ds:[fOne]
fld dword ptr [ecx]
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 028h]
fcomp dword ptr [esi]
push edi
fnstsw ax
test ah, 041h
jne near ptr loc_413202
fld dword ptr [ecx + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_413202
fld dword ptr [ecx + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne near ptr loc_413202
fld dword ptr [ecx]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_413202
fld dword ptr [ecx + 4]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_413202
fld dword ptr [ecx + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_413202
fstp st(0)
fld dword ptr [ecx + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jnp short loc_4131c5
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jnp short loc_4131c5
fld dword ptr [ecx + 018h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp short loc_4131c5
fld dword ptr [ecx + 010h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4131c5
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je short loc_4131c5
fld dword ptr [ecx + 018h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_4131cb
loc_4131c5:
inc dword ptr ds:[unk_9655d0]
loc_4131cb:
mov edi, dword ptr [esp + 030h]
push edi
push ecx
push esi
call near ptr sub_411ec0
xor edx, edx
mov byte ptr [edi + 020h], dl
mov byte ptr [edi + 021h], dl
add esi, 018h
mov ax, word ptr [esi]
add esp, 0Ch
add edi, 023h
mov word ptr [edi], ax
mov cl, byte ptr [esi + 2]
mov eax, dword ptr [esp + 034h]
mov byte ptr [edi + 2], cl
pop edi
mov dword ptr [eax], edx
mov al, 1
pop esi
add esp, 01Ch
ret
loc_413202:
fld dword ptr [esi]
push ebx
fsub dword ptr [ecx]
fld dword ptr [esi]
fsub dword ptr [ecx + 010h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4132fa
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_4132fe
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_4132fe
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_4132fe
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp short loc_4132fe
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_4132fe
mov edx, dword ptr [esi]
fstp st(0)
mov eax, dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 014h], eax
mov edi, eax
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0BF800000h
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_41330a
loc_4132fa:
fstp st(0)
fstp st(0)
loc_4132fe:
mov ebx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
loc_41330a:
fld dword ptr [ecx]
fsub dword ptr [esi + 0Ch]
fld dword ptr [ecx + 010h]
fsub dword ptr [esi + 0Ch]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_413400
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_413404
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_413404
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_413404
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp short loc_413404
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_413404
mov edx, dword ptr [esi + 0Ch]
fstp st(0)
mov eax, dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 020h], eax
mov edi, eax
mov dword ptr [esp + 01Ch], 03F800000h
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_413404
loc_413400:
fstp st(0)
fstp st(0)
loc_413404:
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 014h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4134f8
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne near ptr loc_4134fc
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4134fc
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_4134fc
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp short loc_4134fc
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4134fc
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov eax, dword ptr [esi + 4]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 020h], eax
mov edi, eax
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 0BF800000h
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_4134fc
loc_4134f8:
fstp st(0)
fstp st(0)
loc_4134fc:
fld dword ptr [ecx + 4]
fsub dword ptr [esi + 010h]
fld dword ptr [ecx + 014h]
fsub dword ptr [esi + 010h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4135f0
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne near ptr loc_4135f4
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4135f4
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_4135f4
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jp short loc_4135f4
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4135f4
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov eax, dword ptr [esi + 010h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 020h], eax
mov edi, eax
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 03F800000h
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_4135f4
loc_4135f0:
fstp st(0)
fstp st(0)
loc_4135f4:
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 018h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4136e8
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne near ptr loc_4136ec
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4136ec
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_4136ec
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_4136ec
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4136ec
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 020h], eax
mov edi, eax
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 0BF800000h
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_4136ec
loc_4136e8:
fstp st(0)
fstp st(0)
loc_4136ec:
fld dword ptr [ecx + 8]
fsub dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [esi + 014h]
fld st(0)
fmul st(0), st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_4137e0
fld st(1)
fsub st(0), st(1)
fdivr st(0), st(2)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne near ptr loc_4137e4
fld dword ptr [esp + 030h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4137e4
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_4137e4
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_4137e4
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4137e4
mov edx, dword ptr [esp + 030h]
fstp st(0)
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esi + 014h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 020h], eax
mov edi, eax
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_4137e4
loc_4137e0:
fstp st(0)
fstp st(0)
loc_4137e4:
mov eax, dword ptr [esp + 038h]
fld st(0)
fcomp dword ptr [eax]
fnstsw ax
test ah, 5
jp near ptr loc_4138b6
mov eax, dword ptr [esp + 034h]
push ebp
mov ebp, eax
mov dword ptr [ebp], edx
mov dword ptr [ebp + 4], edi
mov edi, dword ptr [esp + 014h]
lea edx, [eax + 010h]
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], edi
mov dword ptr [ebp + 8], ebx
lea edx, [esi + 018h]
mov bx, word ptr [edx]
lea edi, [eax + 023h]
mov word ptr [edi], bx
mov dl, byte ptr [edx + 2]
mov byte ptr [edi + 2], dl
xor edx, edx
mov byte ptr [eax + 020h], dl
mov byte ptr [eax + 021h], dl
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [eax]
pop ebp
fld dword ptr [ecx + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jnp short loc_4138a0
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jnp short loc_4138a0
fld dword ptr [ecx + 018h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp short loc_4138a0
fld dword ptr [ecx + 010h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4138a0
fld dword ptr [ecx + 014h]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je short loc_4138a0
fld dword ptr [ecx + 018h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je short loc_4138a0
mov eax, dword ptr ds:[unk_9655d0]
pop ebx
inc eax
pop edi
mov dword ptr ds:[unk_9655d0], eax
mov al, 1
pop esi
add esp, 01Ch
ret
loc_4138a0:
mov eax, dword ptr ds:[unk_9655d0]
pop ebx
add eax, 2
pop edi
mov dword ptr ds:[unk_9655d0], eax
mov al, 1
pop esi
add esp, 01Ch
ret
loc_4138b6:
pop ebx
fstp st(0)
pop edi
xor al, al
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
