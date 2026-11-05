.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:near
extern _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane:near
extern _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData:near
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _atexit:near
extern fMinusOne:byte
extern sub_40fc80:near
extern sub_411a80:near
extern sub_412130:near
extern sub_412aa0:near
extern sub_413100:near
extern sub_413960:near
extern sub_4140f0:near
extern sub_416450:near
extern sub_416ba0:near
extern unk_858b8c:byte
extern unk_858bfc:byte
extern unk_858c0c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_965a30:byte
extern unk_965b30:byte
extern unk_966490:byte
extern unk_9664d0:byte
extern unk_9664e0:byte
extern unk_9664e4:byte
extern unk_9664e8:byte
extern unk_9666d0:byte
extern unk_9666e0:byte
extern unk_967040:byte
extern unk_967140:byte
extern unk_967340:byte
extern unk_96734c:byte
extern unk_967350:byte
extern unk_967d40:byte
extern unk_967f40:byte
extern unk_967f4c:byte
extern unk_968940:byte
extern unk_968980:byte
extern unk_968984:byte
extern unk_968988:byte
extern unk_9689c8:byte
extern unk_9689cc:byte
extern unk_9689d0:byte
extern unknown_libname_138:near
extern unknown_libname_139:near
public sub_4185c0
public loc_4185d7
public loc_4185e3
public loc_4185ef
public loc_418619
public loc_41863e
public loc_418730
public loc_418797
public loc_4187b0
public loc_4187d5
public loc_4187e1
public loc_4187f1
public loc_418857
public loc_418870
public loc_4188d1
public loc_4188e0
public loc_4188f7
public loc_418920
public loc_41899e
public loc_4189b7
public loc_418a31
public loc_418a3e
public loc_418a42
public loc_418a62
public loc_418adc
public loc_418aec
public loc_418af0
public loc_418b27
public loc_418b35
public loc_418b37
public loc_418bd5
public loc_418c0e
public loc_418c1a
public loc_418c3b
public loc_418c42
public loc_418c74
public loc_418c80
public loc_418c88
public loc_418c9e
public loc_418cd0
public loc_418d00
public loc_418d27
public loc_418d4d
public loc_418d71
public loc_418d7a
public loc_418da0
public loc_418e18
public loc_418e1d
public loc_418e36
public loc_418e61
public loc_418e70
public loc_418ee8
public loc_418eed
public loc_418f02
public loc_418f24
public loc_418f40
public loc_418f44
public loc_418f60
public loc_418f7d
public loc_418fa0
public loc_419004
public loc_419060
public loc_419150
public loc_419257
public loc_419259
public loc_419261
public loc_419276
public loc_419290
public loc_4193e1
public loc_419419
public loc_419449
public loc_41944b
public loc_419468
public loc_419490
public loc_419574
public loc_4195b5
public loc_4195c2
public loc_4195f2
public loc_41965e
public loc_419668
public loc_4196b2
public loc_4196c5
public loc_419733
public loc_419744
public loc_419758
public loc_419780
public loc_4197a0
public loc_4197e4
public loc_4197f5
public loc_419805
public loc_419848
public loc_419859
public loc_419870
public loc_4198be
public loc_4198d6
public loc_419950
public loc_419968
public loc_419984
public loc_4199d5
public loc_419a03
public loc_419a5e
public loc_419a68
public loc_419aa4
public loc_419ab0
public loc_419ad0
public loc_419b5a
public loc_419b70
public loc_419bc0
public loc_419be0
public loc_419c24
public loc_419c9e
public loc_419cbe
public loc_419ce6
public loc_419d30
public loc_419e05
public loc_419e12
public loc_419e2c
public loc_419e5a
public loc_419ee2
public loc_419ef1
.text segment byte public use32 'CODE'
sub_4185c0:
mov eax, dword ptr ds:[unk_9689d0]
sub esp, 0F0h
test al, 1
jne short loc_4185d7
or eax, 1
mov dword ptr ds:[unk_9689d0], eax
loc_4185d7:
test al, 2
jne short loc_4185e3
or eax, 2
mov dword ptr ds:[unk_9689d0], eax
loc_4185e3:
test al, 4
jne short loc_4185ef
or eax, 4
mov dword ptr ds:[unk_9689d0], eax
loc_4185ef:
test al, 8
jne short loc_418619
or eax, 8
mov dword ptr ds:[unk_9689d0], eax
xor eax, eax
push offset unknown_libname_139
mov dword ptr ds:[unk_9689c8], eax
mov dword ptr ds:[unk_9689cc], eax
call near ptr _atexit
mov eax, dword ptr ds:[unk_9689d0]
add esp, 4
loc_418619:
test al, 010h
jne short loc_41863e
or eax, 010h
mov dword ptr ds:[unk_9689d0], eax
xor eax, eax
push offset unknown_libname_138
mov dword ptr ds:[unk_968980], eax
mov dword ptr ds:[unk_968984], eax
call near ptr _atexit
add esp, 4
loc_41863e:
mov eax, dword ptr [esp + 0100h]
push ebx
mov ebx, dword ptr [eax + 02Ch]
push ebp
push esi
mov esi, dword ptr [esp + 0104h]
mov ebp, dword ptr [esi + 02Ch]
test ebp, ebp
push edi
mov dword ptr [esp + 038h], ebp
je near ptr loc_419ef1
test ebx, ebx
je near ptr loc_419ef1
mov edi, dword ptr [esp + 010Ch]
push offset unk_968988
push edi
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
mov ecx, offset unk_968988
call near ptr _ZN7CMatrixaSERKS_
mov ecx, dword ptr [esp + 0104h]
push ecx
mov ecx, offset unk_968988
call near ptr sub_411a80
mov edx, dword ptr [esi + 024h]
add esi, 018h
push esi
lea eax, [esp + 09Ch]
push offset unk_968988
push eax
mov dword ptr [esp + 070h], edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 064h], ecx
mov ecx, dword ptr [esp + 011Ch]
mov dword ptr [esp + 068h], edx
push ecx
lea edx, [esp + 068h]
push edx
mov dword ptr [esp + 074h], eax
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 014h
test al, al
je near ptr loc_419ef1
mov eax, dword ptr [esp + 0104h]
push offset unk_968940
push eax
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
mov ecx, offset unk_968940
call near ptr _ZN7CMatrixaSERKS_
push edi
mov ecx, offset unk_968940
call near ptr sub_411a80
cmp word ptr [ebp], 0
mov dword ptr [esp + 014h], 0
jle short loc_418797
xor esi, esi
jmp short loc_418730
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_418730:
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + esi*1 + 0Ch]
lea edi, [esi + unk_967f40]
mov dword ptr [edi + 0Ch], edx
mov eax, dword ptr [ebp + 8]
add eax, esi
push eax
lea ecx, [esp + 09Ch]
push offset unk_968988
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ebp + 8]
lea edx, [ecx + esi*1 + 010h]
mov ax, word ptr [edx]
add edi, 010h
mov word ptr [edi], ax
mov cl, byte ptr [edx + 2]
mov eax, dword ptr [esp + 020h]
mov byte ptr [edi + 2], cl
movsx edx, word ptr [ebp]
add esp, 0Ch
inc eax
add esi, 014h
cmp eax, edx
mov dword ptr [esp + 014h], eax
jl short loc_418730
loc_418797:
xor esi, esi
cmp word ptr [ebp], si
mov dword ptr [esp + 028h], esi
jle short loc_4187e1
mov edi, offset unk_967f40
jmp short loc_4187b0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4187b0:
mov eax, dword ptr [esp + 0110h]
push eax
push edi
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 8
test al, al
je short loc_4187d5
mov eax, dword ptr [esp + 028h]
mov dword ptr [eax*4 + unk_967d40], esi
inc eax
mov dword ptr [esp + 028h], eax
loc_4187d5:
movsx ecx, word ptr [ebp]
inc esi
add edi, 014h
cmp esi, ecx
jl short loc_4187b0
loc_4187e1:
cmp word ptr [ebx], 0
mov dword ptr [esp + 014h], 0
jle short loc_418857
xor esi, esi
loc_4187f1:
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [edx + esi*1 + 0Ch]
lea edi, [esi + unk_967340]
mov dword ptr [edi + 0Ch], eax
mov ecx, dword ptr [ebx + 8]
add ecx, esi
push ecx
lea edx, [esp + 09Ch]
push offset unk_968940
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [ebx + 8]
lea edx, [ecx + esi*1 + 010h]
mov ax, word ptr [edx]
add edi, 010h
mov word ptr [edi], ax
mov cl, byte ptr [edx + 2]
mov eax, dword ptr [esp + 020h]
mov byte ptr [edi + 2], cl
movsx edx, word ptr [ebx]
add esp, 0Ch
inc eax
add esi, 014h
cmp eax, edx
mov dword ptr [esp + 014h], eax
jl short loc_4187f1
loc_418857:
xor edi, edi
xor esi, esi
cmp word ptr [ebx], si
mov dword ptr [esp + 048h], edi
jle short loc_4188e0
mov edx, dword ptr [esp + 0108h]
mov ecx, offset unk_96734c
loc_418870:
fld dword ptr [ecx]
fadd dword ptr [ecx - 0Ch]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_4188d1
fld dword ptr [ecx - 0Ch]
fsub dword ptr [ecx]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4188d1
fld dword ptr [ecx]
fadd dword ptr [ecx - 8]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_4188d1
fld dword ptr [ecx - 8]
fsub dword ptr [ecx]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 041h
je short loc_4188d1
fld dword ptr [ecx]
fadd dword ptr [ecx - 4]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jnp short loc_4188d1
fld dword ptr [ecx - 4]
fsub dword ptr [ecx]
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_4188d1
mov dword ptr [edi*4 + unk_967140], esi
inc edi
loc_4188d1:
movsx eax, word ptr [ebx]
inc esi
add ecx, 014h
cmp esi, eax
jl short loc_418870
mov dword ptr [esp + 048h], edi
loc_4188e0:
mov eax, dword ptr [esp + 028h]
test eax, eax
jne short loc_4188f7
mov al, byte ptr [ebp + 6]
test al, al
jne short loc_4188f7
test edi, edi
je near ptr loc_419ef1
loc_4188f7:
mov al, byte ptr [ebx + 7]
xor ebp, ebp
test al, 1
mov dword ptr [esp + 050h], ebp
je near ptr loc_418a42
mov al, byte ptr [ebx + 6]
test al, al
je near ptr loc_418a42
xor esi, esi
test al, al
jle near ptr loc_41899e
xor edi, edi
nop
loc_418920:
movsx eax, word ptr [ebx]
mov ecx, dword ptr [ebx + 010h]
add eax, esi
lea edx, [eax + eax*4]
mov eax, dword ptr [ecx + edi*1 + 0Ch]
mov dword ptr [edx*4 + unk_96734c], eax
mov ecx, dword ptr [ebx + 010h]
add ecx, edi
push ecx
lea edx, [esp + 09Ch]
push offset unk_968940
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
movsx ecx, word ptr [ebx]
add ecx, esi
lea ecx, [ecx + ecx*4]
lea edx, [ecx*4 + unk_967340]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
movsx eax, word ptr [ebx]
mov ecx, dword ptr [ebx + 010h]
add eax, esi
lea edx, [ecx + edi*1 + 010h]
lea eax, [eax + eax*4]
lea ecx, [eax*4 + unk_967350]
mov ax, word ptr [edx]
mov word ptr [ecx], ax
mov dl, byte ptr [edx + 2]
mov byte ptr [ecx + 2], dl
movsx eax, byte ptr [ebx + 6]
add esp, 0Ch
inc esi
add edi, 024h
cmp esi, eax
jl short loc_418920
loc_41899e:
mov al, byte ptr [ebx + 6]
xor esi, esi
test al, al
jle near ptr loc_418a42
mov edx, dword ptr [esp + 0108h]
mov edi, offset unk_967140
loc_4189b7:
movsx eax, word ptr [ebx]
add eax, esi
lea ecx, [eax + eax*4]
lea ecx, [ecx*4 + unk_967340]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_418a31
fld dword ptr [ecx]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_418a31
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_418a31
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 041h
je short loc_418a31
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jnp short loc_418a31
fld dword ptr [ecx + 8]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_418a31
mov dword ptr [edi], esi
add edi, 4
inc ebp
cmp edi, offset unk_967340
jge short loc_418a3e
loc_418a31:
movsx ecx, byte ptr [ebx + 6]
inc esi
cmp esi, ecx
jl near ptr loc_4189b7
loc_418a3e:
mov dword ptr [esp + 050h], ebp
loc_418a42:
xor edi, edi
xor edx, edx
cmp word ptr [ebx + 2], dx
mov dword ptr [esp + 04Ch], edi
jle near ptr loc_418af0
fld dword ptr [esp + 058h]
xor esi, esi
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 024h]
loc_418a62:
mov ecx, dword ptr [ebx + 0Ch]
fld dword ptr [esp + 024h]
fcomp dword ptr [ecx + esi*1]
add ecx, esi
fnstsw ax
test ah, 5
jnp short loc_418adc
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 064h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_418adc
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 064h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jnp short loc_418adc
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 064h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
je short loc_418adc
fld dword ptr [esp + 060h]
fadd dword ptr [esp + 064h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jnp short loc_418adc
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 064h]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
je short loc_418adc
mov dword ptr [edi*4 + unk_967040], edx
inc edi
cmp edi, 040h
jge short loc_418aec
loc_418adc:
movsx eax, word ptr [ebx + 2]
inc edx
add esi, 01Ch
cmp edx, eax
jl near ptr loc_418a62
loc_418aec:
mov dword ptr [esp + 04Ch], edi
loc_418af0:
push ebx
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
mov ax, word ptr [ebx + 4]
mov ecx, dword ptr [ebx + 01Ch]
xor ebp, ebp
xor esi, esi
add esp, 4
cmp ax, si
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 044h], ebp
je near ptr loc_418c88
test byte ptr [ebx + 7], 2
je near ptr loc_418c3b
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 02Ch], esi
loc_418b27:
test byte ptr [ebx + 7], 2
je short loc_418b35
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [edx - 4]
jmp short loc_418b37
loc_418b35:
xor eax, eax
loc_418b37:
cmp dword ptr [esp + 014h], eax
jge near ptr loc_418c88
fld dword ptr [esp + 058h]
mov edi, dword ptr [ebx + 018h]
mov ecx, dword ptr [esp + 02Ch]
fadd dword ptr [esp + 064h]
sub edi, ecx
sub edi, 020h
fcomp dword ptr [edi]
fnstsw ax
test ah, 5
jnp near ptr loc_418c1a
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 064h]
fcomp dword ptr [edi + 0Ch]
fnstsw ax
test ah, 041h
je near ptr loc_418c1a
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 064h]
fcomp dword ptr [edi + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_418c1a
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 064h]
fcomp dword ptr [edi + 010h]
fnstsw ax
test ah, 041h
je short loc_418c1a
fld dword ptr [esp + 060h]
fadd dword ptr [esp + 064h]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 5
jnp short loc_418c1a
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 064h]
fcomp dword ptr [edi + 014h]
fnstsw ax
test ah, 041h
je short loc_418c1a
movsx esi, word ptr [edi + 018h]
movsx eax, word ptr [edi + 01Ah]
cmp esi, eax
jg short loc_418c1a
lea ebp, [esi + esi*4]
shl ebp, 1
loc_418bd5:
mov ecx, dword ptr [ebx + 01Ch]
mov edx, dword ptr [ebx + 018h]
add ecx, ebp
push ecx
mov ecx, dword ptr [ebx + 014h]
lea eax, [edx + esi*8]
push eax
push ecx
lea edx, [esp + 064h]
push edx
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
je short loc_418c0e
mov eax, dword ptr [esp + 044h]
mov dword ptr [eax*4 + unk_9666e0], esi
inc eax
cmp eax, 0257h
mov dword ptr [esp + 044h], eax
jge short loc_418c1a
loc_418c0e:
movsx eax, word ptr [edi + 01Ah]
inc esi
add ebp, 0Ah
cmp esi, eax
jle short loc_418bd5
loc_418c1a:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 044h]
mov edi, dword ptr [esp + 04Ch]
inc ecx
add eax, 01Ch
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 02Ch], eax
jmp near ptr loc_418b27
loc_418c3b:
cmp ax, si
jle short loc_418c88
xor edi, edi
loc_418c42:
mov ecx, dword ptr [ebx + 01Ch]
mov edx, dword ptr [ebx + 018h]
add ecx, edi
push ecx
mov ecx, dword ptr [ebx + 014h]
lea eax, [edx + esi*8]
push eax
push ecx
lea edx, [esp + 064h]
push edx
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
je short loc_418c74
mov dword ptr [ebp*4 + unk_9666e0], esi
inc ebp
cmp ebp, 0257h
jge short loc_418c80
loc_418c74:
movsx eax, word ptr [ebx + 4]
inc esi
add edi, 0Ah
cmp esi, eax
jl short loc_418c42
loc_418c80:
mov edi, dword ptr [esp + 04Ch]
mov dword ptr [esp + 044h], ebp
loc_418c88:
mov eax, dword ptr [esp + 048h]
xor esi, esi
cmp eax, esi
jne short loc_418c9e
cmp edi, esi
jne short loc_418c9e
cmp ebp, esi
je near ptr loc_419ef1
loc_418c9e:
cmp dword ptr [esp + 028h], esi
mov ecx, dword ptr [esp + 0114h]
mov dword ptr [esp + 020h], esi
mov dword ptr [ecx + 028h], 0BF800000h
mov dword ptr [esp + 018h], esi
jle near ptr loc_418f44
mov ebp, offset unk_967d40
mov dword ptr [esp + 02Ch], ebp
jmp short loc_418cd0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_418cd0:
mov eax, dword ptr [ebp]
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 048h]
lea edx, [ecx + edx*4]
xor edi, edi
test eax, eax
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 01Ch], 06753C21Ch
jle near ptr loc_418d7a
nop
loc_418d00:
movsx ecx, word ptr [ebx]
mov eax, dword ptr [edi*4 + unk_967140]
cmp eax, ecx
jge short loc_418d27
mov edx, esi
imul edx, edx, 02Ch
lea ecx, [esp + 01Ch]
push ecx
add edx, dword ptr [esp + 0118h]
mov ecx, dword ptr [ebx + 8]
lea eax, [eax + eax*4]
jmp short loc_418d4d
loc_418d27:
test byte ptr [ebx + 7], 1
je short loc_418d71
mov dl, byte ptr [ebx + 6]
test dl, dl
je short loc_418d71
lea edx, [esp + 01Ch]
push edx
mov edx, esi
imul edx, edx, 02Ch
add edx, dword ptr [esp + 0118h]
sub eax, ecx
mov ecx, dword ptr [ebx + 010h]
lea eax, [eax + eax*8]
loc_418d4d:
push edx
lea edx, [ecx + eax*4]
mov eax, dword ptr [ebp]
lea eax, [eax + eax*4]
lea ecx, [eax*4 + unk_967f40]
push edx
push ecx
call near ptr sub_416450
add esp, 010h
test al, al
je short loc_418d71
mov byte ptr [esp + 013h], 1
loc_418d71:
mov eax, dword ptr [esp + 048h]
inc edi
cmp edi, eax
jl short loc_418d00
loc_418d7a:
mov ecx, dword ptr [esp + 04Ch]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 014h], eax
jle near ptr loc_418e36
mov ecx, dword ptr [esp + 0114h]
mov edx, esi
imul edx, edx, 02Ch
lea edi, [edx + ecx*1]
jmp short loc_418da0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_418da0:
mov eax, dword ptr [eax*4 + unk_967040]
imul eax, eax, 01Ch
lea edx, [esp + 01Ch]
push edx
add eax, dword ptr [ebx + 0Ch]
push edi
push eax
mov eax, dword ptr [ebp]
lea ecx, [eax + eax*4]
lea edx, [ecx*4 + unk_967f40]
push edx
call near ptr sub_412130
add esp, 010h
test al, al
je short loc_418e1d
mov eax, dword ptr [esp + 03Ch]
add eax, 010h
mov dx, word ptr [eax]
lea ecx, [edi + 020h]
mov word ptr [ecx], dx
mov al, byte ptr [eax + 2]
mov byte ptr [ecx + 2], al
mov al, byte ptr [esp + 0120h]
test al, al
je short loc_418e18
mov ecx, dword ptr [esp + 03Ch]
cmp byte ptr [ecx + 011h], 2
ja short loc_418e18
cmp esi, 01Fh
jge short loc_418e18
inc esi
add edi, 02Ch
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 01Ch], 06753C21Ch
mov dword ptr [edi + 028h], 0BF800000h
jmp short loc_418e1d
loc_418e18:
mov byte ptr [esp + 013h], 1
loc_418e1d:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 02Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_418da0
loc_418e36:
mov eax, dword ptr [esp + 044h]
test eax, eax
mov dword ptr [esp + 014h], 0
jle near ptr loc_418f02
mov eax, dword ptr [esp + 0114h]
mov edx, esi
imul edx, edx, 02Ch
lea ecx, [edx + eax*1]
mov dword ptr [esp + 034h], ecx
mov edi, ecx
jmp short loc_418e70
loc_418e61:
mov ecx, dword ptr [esp + 034h]
jmp short loc_418e70
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_418e70:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx*4 + unk_9666e0]
lea edx, [esp + 01Ch]
push edx
mov edx, dword ptr [ebx + 01Ch]
push ecx
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*2]
mov edx, dword ptr [ebx + 018h]
push ecx
mov ecx, dword ptr [ebx + 014h]
lea eax, [edx + eax*8]
push eax
mov eax, dword ptr [ebp]
lea edx, [eax + eax*4]
push ecx
lea eax, [edx*4 + unk_967f40]
push eax
call near ptr sub_416ba0
add esp, 018h
test al, al
je short loc_418eed
mov al, byte ptr [esp + 0120h]
test al, al
je short loc_418ee8
mov ecx, dword ptr [esp + 03Ch]
cmp byte ptr [ecx + 011h], 2
ja short loc_418ee8
cmp esi, 01Fh
jge short loc_418ee8
inc esi
add edi, 02Ch
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 01Ch], 06753C21Ch
mov dword ptr [esp + 034h], edi
mov dword ptr [edi + 028h], 0BF800000h
jmp short loc_418eed
loc_418ee8:
mov byte ptr [esp + 013h], 1
loc_418eed:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 044h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_418e61
loc_418f02:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_418f24
cmp esi, 01Fh
jge short loc_418f40
mov eax, dword ptr [esp + 0114h]
inc esi
mov edx, esi
imul edx, edx, 02Ch
mov dword ptr [edx + eax*1 + 028h], 0BF800000h
loc_418f24:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 028h]
inc eax
add ebp, 4
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 02Ch], ebp
jl near ptr loc_418cd0
loc_418f40:
mov dword ptr [esp + 020h], esi
loc_418f44:
mov ecx, dword ptr [esp + 038h]
test byte ptr [ecx + 7], 1
je near ptr loc_4196b2
mov dl, byte ptr [ecx + 6]
xor eax, eax
test dl, dl
jle short loc_418f7d
xor edx, edx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_418f60:
mov edi, dword ptr [esp + 011Ch]
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [edi + eax*4]
mov dword ptr [edx + esi*1 + 8], edi
movsx esi, byte ptr [ecx + 6]
inc eax
add edx, 024h
cmp eax, esi
jl short loc_418f60
loc_418f7d:
mov al, byte ptr [ecx + 6]
test al, al
mov dword ptr [esp + 014h], 0
jle near ptr loc_419004
mov ebp, dword ptr [esp + 038h]
xor esi, esi
mov edi, offset unk_967f40
jmp short loc_418fa0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_418fa0:
mov ecx, dword ptr [ebp + 010h]
mov edx, dword ptr [esi + ecx*1 + 0Ch]
mov dword ptr [edi + 0Ch], edx
mov eax, dword ptr [ebp + 010h]
add eax, esi
push eax
lea ecx, [esp + 09Ch]
push offset unk_968988
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ebp + 010h]
lea edx, [esi + ecx*1 + 010h]
mov cx, word ptr [edx]
lea eax, [edi + 010h]
mov word ptr [eax], cx
mov dl, byte ptr [edx + 2]
mov byte ptr [eax + 2], dl
mov eax, dword ptr [esp + 020h]
movsx ecx, byte ptr [ebp + 6]
add esp, 0Ch
inc eax
add esi, 024h
add edi, 014h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl short loc_418fa0
loc_419004:
mov edx, dword ptr [esp + 038h]
mov al, byte ptr [edx + 6]
test al, al
mov dword ptr [esp + 014h], 0
jle near ptr loc_419968
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 0114h]
imul eax, eax, 02Ch
mov edx, dword ptr [esp + 011Ch]
lea ebp, [eax + ecx*1]
lea eax, [ebp + 028h]
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 0118h]
add eax, 020h
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 040h], offset unk_967f4c
loc_419060:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 0110h]
lea eax, [eax + unk_9666d0]
mov byte ptr [eax], 0
mov eax, dword ptr [esp + 040h]
mov dword ptr [ecx], 0BF800000h
fld dword ptr [eax]
fadd dword ptr [eax - 0Ch]
lea ecx, [eax - 0Ch]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp near ptr loc_419668
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax - 0Ch]
fsub dword ptr [eax]
mov eax, edx
fcomp dword ptr [eax + 0Ch]
fnstsw ax
test ah, 041h
je near ptr loc_419668
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax]
mov ecx, edx
fadd dword ptr [eax - 8]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_419668
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax - 8]
fsub dword ptr [eax]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 041h
je near ptr loc_419668
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax]
fadd dword ptr [eax - 4]
mov eax, edx
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 5
jnp near ptr loc_419668
mov eax, dword ptr [esp + 040h]
fld dword ptr [eax - 4]
fsub dword ptr [eax]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
je near ptr loc_419668
mov edx, dword ptr [esp + 038h]
mov edi, dword ptr [edx + 010h]
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 048h]
mov esi, dword ptr [esp + 028h]
add edi, ecx
test eax, eax
mov byte ptr [esp + 013h], 0
mov dword ptr [esp + 030h], 06753C21Ch
mov dword ptr [esp + 034h], 06753C21Ch
mov dword ptr [esp + 018h], 0
jle near ptr loc_419276
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_419150:
mov ecx, dword ptr [esp + 018h]
lea eax, [esp + 030h]
push eax
mov eax, dword ptr [ecx*4 + unk_967140]
lea edx, [eax + eax*4]
mov eax, dword ptr [ebx + 8]
lea ecx, [eax + edx*4]
mov eax, dword ptr [esp + 044h]
push ebp
push ecx
add eax, -0Ch
push eax
call near ptr sub_416450
add esp, 010h
test al, al
je near ptr loc_419261
push ebp
lea edx, [esp + 0ECh]
push offset unk_968940
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 098h], ecx
lea ecx, [ebp + 010h]
push ecx
mov dword ptr [esp + 0A0h], edx
lea edx, [esp + 0E0h]
push offset unk_968940
push edx
mov dword ptr [esp + 0ACh], eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 0A8h]
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esp + 054h]
fsub dword ptr [edx + ecx*1 + 4]
lea eax, [edx + ecx*1]
fld dword ptr [esp + 0A4h]
add esp, 018h
fsub dword ptr [eax]
fld dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
fsubp st(1), st(0)
fld st(2)
fmul st(0), st(3)
fsubp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fadd dword ptr [esp + 094h]
fld st(0)
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jne short loc_419257
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 01Ch]
lea eax, [eax + unk_9666d0]
mov byte ptr [eax], 1
fstp dword ptr [ecx]
push ebp
lea ecx, [esi - 020h]
call near ptr sub_40fc80
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [edx]
lea ecx, [edi + 010h]
mov dword ptr [esi + 8], eax
mov ax, word ptr [ecx]
mov edx, esi
mov word ptr [edx], ax
mov cl, byte ptr [ecx + 2]
mov byte ptr [edx + 2], cl
jmp short loc_419259
loc_419257:
fstp st(0)
loc_419259:
mov dword ptr [esp + 030h], 06753C21Ch
loc_419261:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 048h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl near ptr loc_419150
loc_419276:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
mov dword ptr [esp + 018h], 0
jle near ptr loc_419468
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_419290:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax*4 + unk_967040]
mov eax, dword ptr [ebx + 0Ch]
imul ecx, ecx, 01Ch
lea edx, [esp + 030h]
push edx
add ecx, eax
mov eax, dword ptr [esp + 044h]
push ebp
push ecx
add eax, -0Ch
push eax
call near ptr sub_412130
add esp, 010h
test al, al
je near ptr loc_41944b
push ebp
lea edx, [esp + 0E0h]
push offset unk_968940
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 098h], ecx
lea ecx, [ebp + 010h]
push ecx
mov dword ptr [esp + 0A0h], edx
lea edx, [esp + 0104h]
push offset unk_968940
push edx
mov dword ptr [esp + 0ACh], eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 0ACh]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0B0h], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esp + 0B8h], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 0B4h], edx
mov edx, dword ptr [ecx + 010h]
fcomp dword ptr [eax + edx*1 + 8]
lea ecx, [eax + edx*1]
add esp, 018h
fnstsw ax
test ah, 5
jp near ptr loc_419419
fld dword ptr [esp + 0A0h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_419419
fld dword ptr [esp + 090h]
mov edx, dword ptr [esp + 01Ch]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 08Ch]
fsub dword ptr [ecx]
fld dword ptr [ecx + 0Ch]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
fsubp st(1), st(0)
fld st(2)
fmul st(0), st(3)
fsubp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fadd dword ptr [esp + 094h]
fld st(0)
fcomp dword ptr [edx]
fnstsw ax
test ah, 1
jne near ptr loc_419449
fld st(0)
fsub dword ptr [edx]
fld dword ptr ds:[unk_858c0c]
fmul dword ptr [ecx + 0Ch]
fcompp
fnstsw ax
test ah, 5
jp short loc_4193e1
mov ecx, dword ptr [esp + 030h]
lea edx, [edi + 010h]
mov dword ptr [esp + 034h], ecx
mov cx, word ptr [edx]
lea eax, [ebp + 020h]
mov word ptr [eax], cx
mov dl, byte ptr [edx + 2]
mov byte ptr [esp + 013h], 1
mov byte ptr [eax + 2], dl
loc_4193e1:
mov eax, dword ptr [esp + 014h]
lea eax, [eax + unk_9666d0]
mov byte ptr [eax], 1
mov eax, dword ptr [esp + 01Ch]
push ebp
fstp dword ptr [eax]
lea ecx, [esi - 020h]
call near ptr sub_40fc80
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx]
lea eax, [edi + 010h]
mov dword ptr [esi + 8], edx
mov dx, word ptr [eax]
mov ecx, esi
mov word ptr [ecx], dx
mov al, byte ptr [eax + 2]
mov byte ptr [ecx + 2], al
jmp short loc_41944b
loc_419419:
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp short loc_41944b
mov ecx, dword ptr [esp + 030h]
lea edx, [edi + 010h]
mov dword ptr [esp + 034h], ecx
mov cx, word ptr [edx]
lea eax, [ebp + 020h]
mov word ptr [eax], cx
mov dl, byte ptr [edx + 2]
mov byte ptr [esp + 013h], 1
mov byte ptr [eax + 2], dl
jmp short loc_41944b
loc_419449:
fstp st(0)
loc_41944b:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 04Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 030h], 06753C21Ch
mov dword ptr [esp + 018h], eax
jl near ptr loc_419290
loc_419468:
mov eax, dword ptr [esp + 044h]
mov ecx, 0Bh
mov esi, ebp
lea edi, [esp + 0A4h]
rep movsd
xor esi, esi
test eax, eax
jle near ptr loc_4195c2
mov edi, dword ptr [esp + 014h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_419490:
mov eax, dword ptr [esi*4 + unk_9666e0]
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 0A8h]
push edx
mov edx, dword ptr [ebx + 01Ch]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*2]
mov edx, dword ptr [ebx + 018h]
push ecx
mov ecx, dword ptr [ebx + 014h]
lea eax, [edx + eax*8]
push eax
mov eax, dword ptr [esp + 050h]
push ecx
add eax, -0Ch
push eax
mov dword ptr [esp + 0E4h], 0BF800000h
call near ptr sub_416ba0
add esp, 018h
test al, al
je near ptr loc_4195b5
mov eax, dword ptr [esi*4 + unk_9666e0]
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 054h]
movsx ecx, word ptr [eax + edx*2]
lea eax, [eax + edx*2]
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 06Ch]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 070h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858bfc]
fst dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_419574
mov ecx, dword ptr [esp + 010Ch]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_419574
mov edx, dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esp + 0B4h], edx
mov dword ptr [esp + 0B8h], eax
mov dword ptr [esp + 0BCh], ecx
loc_419574:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 038h]
add edx, -020h
push edx
mov edx, dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 040h]
push eax
lea eax, [edi + unk_9666d0]
push eax
push ebp
add edx, ecx
push edx
lea eax, [esp + 0B8h]
push offset unk_968940
push eax
call near ptr sub_413960
add esp, 01Ch
test al, al
je short loc_4195b5
mov byte ptr [esp + 013h], 1
loc_4195b5:
mov eax, dword ptr [esp + 044h]
inc esi
cmp esi, eax
jl near ptr loc_419490
loc_4195c2:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4195f2
mov eax, dword ptr [esp + 020h]
cmp eax, 01Fh
jge short loc_4195f2
mov edx, eax
mov eax, dword ptr [esp + 024h]
inc edx
add eax, 02Ch
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
lea ebp, [eax - 028h]
mov dword ptr [esp + 02Ch], eax
mov dword ptr [eax], 0BF800000h
loc_4195f2:
mov eax, dword ptr [esp + 014h]
mov cl, byte ptr [eax + unk_9666d0]
test cl, cl
lea eax, [eax + unk_9666d0]
je short loc_41965e
mov edi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 010Ch]
lea esi, [edi - 020h]
push esi
push ecx
lea edx, [esp + 080h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 0118h]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 8], eax
lea esi, [edi - 010h]
push esi
push ecx
lea edx, [esp + 06Ch]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 018h
mov dword ptr [esi + 8], eax
jmp short loc_419668
loc_41965e:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], 0CCBEBC20h
loc_419668:
mov edx, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 01Ch]
add edx, 014h
add ecx, 024h
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 03Ch], ecx
movsx ecx, byte ptr [edx + 6]
inc eax
add edi, 02Ch
add esi, 4
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_419060
jmp near ptr loc_419968
loc_4196b2:
mov al, byte ptr [ecx + 6]
xor ebp, ebp
test al, al
jle near ptr loc_419733
mov edi, dword ptr [esp + 038h]
xor esi, esi
loc_4196c5:
mov edx, dword ptr [edi + 010h]
add edx, esi
push edx
lea eax, [esp + 05Ch]
push offset unk_968988
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
lea ecx, [esi + unk_9664d0]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [edi + 010h]
lea edx, [esi + ecx*1 + 010h]
push edx
lea eax, [esp + 088h]
push offset unk_968988
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi + unk_9664e0], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + unk_9664e4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + unk_9664e8], eax
movsx ecx, byte ptr [edi + 6]
add esp, 018h
inc ebp
add esi, 020h
cmp ebp, ecx
jl short loc_4196c5
loc_419733:
mov ecx, dword ptr [esp + 038h]
mov dl, byte ptr [ecx + 6]
xor eax, eax
test dl, dl
mov dword ptr [esp + 024h], eax
jle short loc_419758
loc_419744:
mov dword ptr [eax*4 + unk_966490], eax
movsx edx, byte ptr [ecx + 6]
inc eax
cmp eax, edx
jl short loc_419744
mov dword ptr [esp + 024h], eax
loc_419758:
test eax, eax
mov dword ptr [esp + 018h], 0
jle near ptr loc_419968
mov ebp, dword ptr [esp + 011Ch]
mov edi, dword ptr [esp + 0118h]
mov esi, offset unk_966490
jmp short loc_419780
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_419780:
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + unk_9666d0], 0
mov eax, dword ptr [esp + 048h]
test eax, eax
mov dword ptr [esp + 014h], 0
jle short loc_4197f5
jmp short loc_4197a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4197a0:
mov eax, dword ptr [esi]
mov edx, eax
imul edx, edx, 02Ch
lea ecx, [ebp + eax*4]
push ecx
mov ecx, dword ptr [esp + 018h]
mov ecx, dword ptr [ecx*4 + unk_967140]
add edx, edi
push edx
lea edx, [ecx + ecx*4]
mov ecx, dword ptr [ebx + 8]
lea edx, [ecx + edx*4]
shl eax, 5
push edx
add eax, offset unk_9664d0
push eax
call near ptr sub_412aa0
add esp, 010h
test al, al
je short loc_4197e4
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + unk_9666d0], 1
loc_4197e4:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 048h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl short loc_4197a0
loc_4197f5:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
mov dword ptr [esp + 014h], 0
jle short loc_419859
loc_419805:
mov eax, dword ptr [esi]
mov edx, eax
imul edx, edx, 02Ch
lea ecx, [ebp + eax*4]
push ecx
mov ecx, dword ptr [esp + 018h]
add edx, edi
push edx
mov edx, dword ptr [ecx*4 + unk_967040]
mov ecx, dword ptr [ebx + 0Ch]
imul edx, edx, 01Ch
add edx, ecx
shl eax, 5
push edx
add eax, offset unk_9664d0
push eax
call near ptr sub_413100
add esp, 010h
test al, al
je short loc_419848
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + unk_9666d0], 1
loc_419848:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 04Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl short loc_419805
loc_419859:
mov eax, dword ptr [esp + 044h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 014h], ecx
jle short loc_4198d6
jmp short loc_419870
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_419870:
mov eax, dword ptr [esi]
mov ecx, dword ptr [ecx*4 + unk_9666e0]
push 0
lea edx, [ebp + eax*4]
mov ebp, dword ptr [ebx + 01Ch]
push edx
mov edx, eax
imul edx, edx, 02Ch
add edx, edi
push edx
lea edx, [ecx + ecx*4]
lea edx, [ebp + edx*2]
push edx
mov edx, dword ptr [ebx + 018h]
lea ecx, [edx + ecx*8]
mov edx, dword ptr [ebx + 014h]
push ecx
shl eax, 5
push edx
add eax, offset unk_9664d0
push eax
call near ptr sub_4140f0
add esp, 01Ch
test al, al
je short loc_4198be
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + unk_9666d0], 1
loc_4198be:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 044h]
mov ebp, dword ptr [esp + 011Ch]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
jl short loc_419870
loc_4198d6:
mov ecx, dword ptr [esp + 018h]
mov al, byte ptr [ecx + unk_9666d0]
test al, al
je short loc_419950
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 010Ch]
imul edx, edx, 02Ch
add edx, edi
push edx
push eax
lea ecx, [esp + 060h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [esi]
mov ecx, dword ptr [eax]
imul edx, edx, 02Ch
add edx, edi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 0118h]
imul ecx, ecx, 02Ch
lea edx, [ecx + edi*1 + 010h]
push edx
push eax
lea ecx, [esp + 08Ch]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [esi]
add esp, 018h
imul edx, edx, 02Ch
lea ecx, [edx + edi*1 + 010h]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_419950:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 024h]
inc eax
add esi, 4
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl near ptr loc_419780
loc_419968:
mov eax, dword ptr [esp + 020h]
test eax, eax
jle short loc_4199d5
mov edi, dword ptr [esp + 0114h]
mov ebp, dword ptr [esp + 010Ch]
mov ecx, eax
mov dword ptr [esp + 024h], ecx
loc_419984:
push edi
lea edx, [esp + 05Ch]
push ebp
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
lea esi, [edi + 010h]
push esi
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 088h]
push ebp
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
add esp, 018h
add edi, 02Ch
dec eax
mov dword ptr [esi + 8], edx
mov dword ptr [esp + 024h], eax
jne short loc_419984
loc_4199d5:
mov eax, dword ptr [esp + 048h]
xor esi, esi
cmp eax, esi
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 030h], esi
jle near ptr loc_419e2c
mov ebp, dword ptr [esp + 038h]
cmp word ptr [ebp + 4], si
jne short loc_419a03
cmp word ptr [ebp + 2], si
je near ptr loc_419e2c
loc_419a03:
mov eax, dword ptr [esp + 0110h]
mov ecx, dword ptr [eax + 024h]
add eax, 018h
push eax
lea edx, [esp + 05Ch]
push offset unk_968940
push edx
mov dword ptr [esp + 090h], ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
cmp word ptr [ebp + 4], si
mov dword ptr [esp + 078h], ecx
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 080h], eax
je short loc_419ab0
mov ecx, dword ptr [esp + 0108h]
mov eax, dword ptr [ecx + 02Ch]
test eax, eax
je short loc_419a5e
push eax
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP14CCollisionData
add esp, 4
loc_419a5e:
xor esi, esi
cmp word ptr [ebp + 4], si
jle short loc_419ab0
xor edi, edi
loc_419a68:
mov edx, dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp + 018h]
add edx, edi
push edx
mov edx, dword ptr [ebp + 014h]
lea ecx, [eax + esi*8]
push ecx
push edx
lea eax, [esp + 084h]
push eax
call near ptr _ZN10CCollision18TestSphereTriangleERK10CColSpherePK16CompressedVectorRK12CColTriangleRK17CColTrianglePlane
add esp, 010h
test al, al
je short loc_419aa4
mov eax, dword ptr [esp + 028h]
mov dword ptr [eax*4 + unk_965b30], esi
inc eax
cmp eax, 0257h
mov dword ptr [esp + 028h], eax
jge short loc_419ab0
loc_419aa4:
movsx ecx, word ptr [ebp + 4]
inc esi
add edi, 0Ah
cmp esi, ecx
jl short loc_419a68
loc_419ab0:
xor edx, edx
cmp word ptr [ebp + 2], dx
jle near ptr loc_419b70
fld dword ptr [esp + 078h]
mov edi, dword ptr [esp + 01Ch]
fadd dword ptr [esp + 084h]
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_419ad0:
mov ecx, dword ptr [ebp + 0Ch]
fcom dword ptr [ecx + esi*1]
add ecx, esi
fnstsw ax
test ah, 5
jnp near ptr loc_419b5a
fld dword ptr [esp + 078h]
fsub dword ptr [esp + 084h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_419b5a
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 084h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jnp short loc_419b5a
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 084h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
je short loc_419b5a
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 084h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jnp short loc_419b5a
fld dword ptr [esp + 080h]
fsub dword ptr [esp + 084h]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
je short loc_419b5a
mov dword ptr [edi*4 + unk_965a30], edx
inc edi
loc_419b5a:
movsx eax, word ptr [ebp + 2]
inc edx
add esi, 01Ch
cmp edx, eax
jl near ptr loc_419ad0
mov dword ptr [esp + 01Ch], edi
fstp st(0)
loc_419b70:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_419cbe
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 0114h]
imul ecx, ecx, 02Ch
mov eax, dword ptr [esp + 048h]
lea esi, [ecx + edx*1]
sub eax, dword ptr [esp + 050h]
test eax, eax
mov dword ptr [esi + 028h], 0BF800000h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 02Ch], eax
jle near ptr loc_419cbe
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 034h], offset unk_967140
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_419bc0:
mov eax, dword ptr [esp + 028h]
xor edi, edi
test eax, eax
mov dword ptr [esp + 054h], 06753C21Ch
mov byte ptr [esp + 013h], 0
jle near ptr loc_419c9e
jmp short loc_419be0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_419be0:
mov eax, dword ptr [edi*4 + unk_965b30]
lea ecx, [esp + 054h]
push ecx
mov ecx, dword ptr [ebp + 01Ch]
lea edx, [eax + eax*4]
lea edx, [ecx + edx*2]
mov ecx, dword ptr [ebp + 018h]
push esi
push edx
lea edx, [ecx + eax*8]
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [esp + 040h]
push edx
push eax
mov eax, dword ptr [ecx]
lea edx, [eax + eax*4]
lea eax, [edx*4 + unk_967340]
push eax
call near ptr sub_416ba0
add esp, 018h
test al, al
je short loc_419c24
mov byte ptr [esp + 013h], 1
loc_419c24:
mov eax, dword ptr [esp + 028h]
inc edi
cmp edi, eax
jl short loc_419be0
mov al, byte ptr [esp + 013h]
test al, al
je short loc_419c9e
fld dword ptr [esi + 010h]
lea eax, [esi + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 06Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 070h]
fld dword ptr [eax + 8]
mov edx, dword ptr [esp + 070h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 020h]
cmp eax, 01Fh
jge short loc_419cbe
mov esi, dword ptr [esp + 024h]
mov edx, eax
mov eax, dword ptr [esp + 030h]
add esi, 02Ch
inc edx
inc eax
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 030h], eax
mov dword ptr [esi + 028h], 0BF800000h
loc_419c9e:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 02Ch]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 034h], edx
jl near ptr loc_419bc0
loc_419cbe:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je near ptr loc_419e2c
mov eax, dword ptr [esp + 048h]
sub eax, dword ptr [esp + 050h]
test eax, eax
jle near ptr loc_419e2c
mov dword ptr [esp + 050h], offset unk_967140
mov dword ptr [esp + 034h], eax
loc_419ce6:
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [edx]
mov ecx, dword ptr [ebx + 8]
lea eax, [eax + eax*4]
lea edx, [ecx + eax*4]
mov eax, dword ptr [esp + 01Ch]
xor edi, edi
test eax, eax
mov dword ptr [esp + 054h], 06753C21Ch
mov dword ptr [esp + 03Ch], edx
jle near ptr loc_419e12
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 0114h]
imul eax, eax, 02Ch
lea esi, [eax + ecx*1]
mov dword ptr [esp + 024h], esi
jmp short loc_419d30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_419d30:
mov eax, dword ptr [edi*4 + unk_965a30]
mov ecx, dword ptr [ebp + 0Ch]
imul eax, eax, 01Ch
lea edx, [esp + 054h]
push edx
add eax, ecx
mov ecx, dword ptr [esp + 054h]
push esi
push eax
mov eax, dword ptr [ecx]
lea edx, [eax + eax*4]
lea eax, [edx*4 + unk_967340]
push eax
call near ptr sub_412130
add esp, 010h
test al, al
je near ptr loc_419e05
mov ecx, dword ptr [edi*4 + unk_965a30]
mov edx, dword ptr [ebp + 0Ch]
imul ecx, ecx, 01Ch
lea eax, [ecx + edx*1 + 018h]
mov dx, word ptr [eax]
lea ecx, [esi + 020h]
mov word ptr [ecx], dx
mov al, byte ptr [eax + 2]
mov byte ptr [ecx + 2], al
mov ecx, dword ptr [esp + 03Ch]
add ecx, 010h
mov ax, word ptr [ecx]
lea edx, [esi + 023h]
mov word ptr [edx], ax
mov cl, byte ptr [ecx + 2]
lea eax, [esi + 010h]
mov byte ptr [edx + 2], cl
fld dword ptr [eax]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 06Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 070h]
fld dword ptr [eax + 8]
mov ecx, dword ptr [esp + 070h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 074h]
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 020h]
cmp eax, 01Fh
jge short loc_419e12
mov esi, dword ptr [esp + 024h]
mov edx, eax
mov eax, dword ptr [esp + 030h]
add esi, 02Ch
inc edx
inc eax
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 030h], eax
mov dword ptr [esi + 028h], 0BF800000h
loc_419e05:
mov eax, dword ptr [esp + 01Ch]
inc edi
cmp edi, eax
jl near ptr loc_419d30
loc_419e12:
mov ecx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 034h]
add ecx, 4
dec eax
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 034h], eax
jne near ptr loc_419ce6
loc_419e2c:
mov ecx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 030h]
mov eax, ecx
sub eax, esi
cmp eax, ecx
jge near ptr loc_419ee2
mov edx, dword ptr [esp + 0114h]
mov ecx, eax
imul ecx, ecx, 02Ch
lea esi, [ecx + edx*1 + 020h]
mov ecx, dword ptr [esp + 020h]
sub ecx, eax
mov dword ptr [esp + 024h], ecx
loc_419e5a:
mov ebx, dword ptr [esp + 0104h]
lea edi, [esi - 020h]
push edi
lea eax, [esp + 05Ch]
push ebx
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [edi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
lea edi, [esi - 010h]
push edi
lea ecx, [esp + 088h]
push ebx
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [edi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [edi + 8], edx
mov eax, esi
mov cx, word ptr [eax]
xor edx, edx
mov dl, byte ptr [eax + 2]
lea eax, [esi + 3]
mov edi, eax
mov bp, word ptr [edi]
mov ebx, esi
mov word ptr [ebx], bp
add esp, 018h
mov dword ptr [esp + 054h], edx
mov dl, byte ptr [edi + 2]
mov byte ptr [ebx + 2], dl
mov edx, dword ptr [esp + 054h]
mov word ptr [eax], cx
mov byte ptr [eax + 2], dl
mov eax, dword ptr [esp + 024h]
add esi, 02Ch
dec eax
mov dword ptr [esp + 024h], eax
jne near ptr loc_419e5a
loc_419ee2:
mov eax, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0F0h
ret
loc_419ef1:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0F0h
ret
db 090h,090h
.text ends
end
