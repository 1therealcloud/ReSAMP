.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern _scaleVector:near
extern sub_411ec0:near
public sub_412130
public loc_4121e7
public loc_4121fe
public loc_412208
public loc_412254
public loc_41226b
public loc_412272
public loc_4122a3
public loc_4122b7
public loc_4122c1
public loc_412346
public loc_41235e
public loc_412369
public loc_4123b6
public loc_4123ce
public loc_4123d6
public loc_412408
public loc_41241d
public loc_412428
public loc_412491
public loc_4124a8
public loc_4124af
public loc_4124f8
public loc_41250c
public loc_41250e
public loc_412511
public loc_412528
public loc_412554
public loc_412557
public loc_41256e
public loc_412581
public loc_412584
public loc_412599
public loc_412672
public loc_4126f2
.text segment byte public use32 'CODE'
sub_412130:
sub esp, 018h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
push edi
mov edi, dword ptr [esp + 02Ch]
fld dword ptr [edi]
fadd dword ptr [edi + 0Ch]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jp near ptr loc_4122c1
fld dword ptr [edi + 4]
fadd dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 4]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jp short loc_412208
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4121e7
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
jmp near ptr loc_412557
loc_4121e7:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_4121fe
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
jmp near ptr loc_412584
loc_4121fe:
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
jmp near ptr loc_412511
loc_412208:
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 010h]
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fnstsw ax
fcomp dword ptr [esi + 8]
test ah, 041h
fnstsw ax
jne short loc_412272
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_412254
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 010h]
jmp near ptr loc_412557
loc_412254:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_41226b
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 010h]
jmp near ptr loc_412584
loc_41226b:
mov edx, dword ptr [esi]
jmp near ptr loc_41250e
loc_412272:
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4122a3
mov eax, dword ptr [esi]
jmp near ptr loc_412554
loc_4122a3:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_4122b7
mov ecx, dword ptr [esi]
jmp near ptr loc_412581
loc_4122b7:
mov edx, dword ptr [esi]
mov eax, dword ptr [edi + 4]
jmp near ptr loc_412511
loc_4122c1:
fld dword ptr [edi]
fcomp dword ptr [esi + 0Ch]
fld dword ptr [edi + 4]
fadd dword ptr [edi + 0Ch]
fnstsw ax
fcomp dword ptr [esi + 4]
test ah, 041h
fnstsw ax
jne near ptr loc_412428
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 4]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jp short loc_412369
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_412346
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 4]
jmp near ptr loc_412557
loc_412346:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_41235e
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 4]
jmp near ptr loc_412584
loc_41235e:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 4]
jmp near ptr loc_412511
loc_412369:
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 010h]
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fnstsw ax
fcomp dword ptr [esi + 8]
test ah, 041h
fnstsw ax
jne short loc_4123d6
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4123b6
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 010h]
jmp near ptr loc_412557
loc_4123b6:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_4123ce
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 010h]
jmp near ptr loc_412584
loc_4123ce:
mov edx, dword ptr [esi + 0Ch]
jmp near ptr loc_41250e
loc_4123d6:
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_412408
mov eax, dword ptr [esi + 0Ch]
jmp near ptr loc_412554
loc_412408:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_41241d
mov ecx, dword ptr [esi + 0Ch]
jmp near ptr loc_412581
loc_41241d:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 4]
jmp near ptr loc_412511
loc_412428:
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 4]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jp short loc_4124af
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_412491
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 4]
jmp near ptr loc_412557
loc_412491:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_4124a8
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + 4]
jmp near ptr loc_412584
loc_4124a8:
mov edx, dword ptr [edi]
mov eax, dword ptr [esi + 4]
jmp short loc_412511
loc_4124af:
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 010h]
fld dword ptr [edi + 8]
fadd dword ptr [edi + 0Ch]
fnstsw ax
fcomp dword ptr [esi + 8]
test ah, 041h
fnstsw ax
jne short loc_412528
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4124f8
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 010h]
jmp short loc_412557
loc_4124f8:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_41250c
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + 010h]
jmp short loc_412584
loc_41250c:
mov edx, dword ptr [edi]
loc_41250e:
mov eax, dword ptr [esi + 010h]
loc_412511:
mov ecx, dword ptr [edi + 8]
mov dword ptr [esp + 01Ch], edx
mov edx, ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 018h], edx
jmp short loc_412599
loc_412528:
test ah, 5
jnp near ptr loc_4126f2
fld dword ptr [edi + 8]
fsub dword ptr [edi + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_4126f2
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_41256e
mov eax, dword ptr [edi]
loc_412554:
mov ecx, dword ptr [edi + 4]
loc_412557:
mov edx, dword ptr [esi + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, edx
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 018h], eax
jmp short loc_412599
loc_41256e:
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne near ptr loc_412672
mov ecx, dword ptr [edi]
loc_412581:
mov edx, dword ptr [edi + 4]
loc_412584:
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 01Ch], ecx
mov ecx, eax
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 018h], ecx
loc_412599:
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 020h]
lea edx, [esp + 010h]
push edx
lea eax, [esp + 020h]
push edi
push eax
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], ebp
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 01Ch]
call near ptr CVector__MagnitudeSqr
fst dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 038h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp near ptr loc_4126f2
fld dword ptr [esp + 02Ch]
fsqrt
fst dword ptr [esp + 030h]
fcomp dword ptr [edi + 0Ch]
fnstsw ax
test ah, 041h
jp near ptr loc_4126f2
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], eax
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 018h]
push eax
call near ptr _scaleVector
mov ebx, dword ptr [eax]
mov ecx, dword ptr [esp + 040h]
lea edx, [ecx + 010h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
lea edx, [edi + 010h]
mov bx, word ptr [edx]
lea eax, [ecx + 020h]
mov word ptr [eax], bx
mov dl, byte ptr [edx + 2]
mov byte ptr [eax + 2], dl
add esp, 0Ch
add esi, 018h
mov dx, word ptr [esi]
lea eax, [ecx + 023h]
mov word ptr [eax], dx
mov dl, byte ptr [esi + 2]
mov byte ptr [eax + 2], dl
fld dword ptr [edi + 0Ch]
fsub dword ptr [esp + 030h]
mov eax, dword ptr [esp + 02Ch]
pop edi
pop esi
fstp dword ptr [ecx + 028h]
mov ecx, dword ptr [esp + 030h]
pop ebp
mov dword ptr [ecx], eax
mov al, 1
pop ebx
add esp, 018h
ret
loc_412672:
mov ebx, dword ptr [esp + 034h]
push ebx
push edi
push esi
call near ptr sub_411ec0
fld dword ptr [ebx + 028h]
fadd dword ptr [edi + 0Ch]
lea eax, [ebx + 010h]
lea ecx, [esp + 028h]
fstp dword ptr [ebx + 028h]
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
push ecx
call near ptr CVector__Scale_0
push eax
lea edx, [esp + 02Ch]
push ebx
push edx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, ebx
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
add edi, 010h
mov dx, word ptr [edi]
lea ecx, [ebx + 020h]
mov word ptr [ecx], dx
mov al, byte ptr [edi + 2]
add esp, 024h
mov byte ptr [ecx + 2], al
mov eax, dword ptr [esp + 038h]
add esi, 018h
mov cx, word ptr [esi]
add ebx, 023h
mov word ptr [ebx], cx
mov dl, byte ptr [esi + 2]
pop edi
pop esi
mov byte ptr [ebx + 2], dl
pop ebp
mov dword ptr [eax], 0
mov al, 1
pop ebx
add esp, 018h
ret
loc_4126f2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
