.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21LineRadarBoxCollisionR9CVector2DRKS_S2_:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
public _ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_
public loc_5850df
public loc_5850e1
public loc_585129
public loc_58512b
public loc_585173
public loc_585175
public loc_5851bd
public loc_5851bf
public loc_5851d8
public loc_5851e0
public loc_585209
public loc_58523c
public loc_585285
public loc_585294
public loc_58529c
public loc_5852b1
public loc_5852b5
public loc_5852d0
public loc_5852f7
public loc_585307
public loc_58530b
public loc_585317
public loc_5853c1
.text segment byte public use32 'CODE'
_ZN6CRadar13ClipRadarPolyEP9CVector2DPKS0_:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 04Ch
push ebx
mov ebx, dword ptr [ebp + 0Ch]
fld dword ptr [ebx]
push esi
fcomp dword ptr ds:[fMinusOne]
push edi
xor edi, edi
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 018h], 0FFFFFFFFh
fnstsw ax
mov dword ptr [esp + 038h], 03F800000h
mov dword ptr [esp + 03Ch], 0BF800000h
test ah, 5
mov dword ptr [esp + 040h], 03F800000h
mov dword ptr [esp + 044h], 03F800000h
mov dword ptr [esp + 048h], 0BF800000h
mov dword ptr [esp + 04Ch], 03F800000h
mov dword ptr [esp + 050h], 0BF800000h
mov dword ptr [esp + 054h], 0BF800000h
jnp short loc_5850df
fld dword ptr [ebx]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_5850df
fld dword ptr [ebx + 4]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_5850df
fld dword ptr [ebx + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_5850df
mov al, 1
jmp short loc_5850e1
loc_5850df:
xor al, al
loc_5850e1:
fld dword ptr [ebx + 8]
mov byte ptr [esp + 014h], al
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_585129
fld dword ptr [ebx + 8]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_585129
fld dword ptr [ebx + 0Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_585129
fld dword ptr [ebx + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_585129
mov al, 1
jmp short loc_58512b
loc_585129:
xor al, al
loc_58512b:
fld dword ptr [ebx + 010h]
mov byte ptr [esp + 015h], al
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_585173
fld dword ptr [ebx + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_585173
fld dword ptr [ebx + 014h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_585173
fld dword ptr [ebx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_585173
mov al, 1
jmp short loc_585175
loc_585173:
xor al, al
loc_585175:
fld dword ptr [ebx + 018h]
mov byte ptr [esp + 016h], al
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_5851bd
fld dword ptr [ebx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_5851bd
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_5851bd
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_5851bd
mov al, 1
jmp short loc_5851bf
loc_5851bd:
xor al, al
loc_5851bf:
lea edx, [esp + 014h]
mov ecx, ebx
dec edx
mov byte ptr [esp + 017h], al
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 030h], edx
jmp short loc_5851e0
loc_5851d8:
mov edx, dword ptr [esp + 030h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5851e0:
mov eax, dword ptr [esp + 020h]
inc eax
cmp byte ptr [edx + eax*1], 0
mov dword ptr [esp + 02Ch], eax
je short loc_585209
mov edx, dword ptr [ebp + 8]
mov esi, dword ptr [ecx]
lea edx, [edx + edi*8]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
inc edi
mov dword ptr [esp + 010h], edi
mov dword ptr [edx + 4], esi
jmp near ptr loc_585317
loc_585209:
mov esi, eax
add eax, -2
and eax, 3
lea eax, [ebx + eax*8]
push eax
push ecx
mov ecx, dword ptr [ebp + 8]
lea edx, [ecx + edi*8]
push edx
and esi, 3
call near ptr _Z21LineRadarBoxCollisionR9CVector2DRKS_S2_
mov edi, eax
add esp, 0Ch
cmp edi, -1
je short loc_58523c
mov eax, dword ptr [esp + 010h]
inc eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 010h], eax
loc_58523c:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ebp + 8]
lea eax, [eax + ecx*8]
mov ecx, dword ptr [esp + 01Ch]
lea edx, [ebx + esi*8]
push edx
push ecx
push eax
mov dword ptr [esp + 040h], eax
call near ptr _Z21LineRadarBoxCollisionR9CVector2DRKS_S2_
add esp, 0Ch
cmp eax, -1
mov dword ptr [esp + 028h], eax
je near ptr loc_58530b
cmp edi, -1
jne near ptr loc_585307
cmp dword ptr [esp + 018h], edi
jne short loc_5852b5
mov edi, dword ptr [esp + 020h]
mov esi, 3
cmp edi, esi
jg short loc_5852b5
loc_585285:
test esi, esi
lea edx, [esp + 020h]
jne short loc_585294
lea eax, [ebx + 018h]
push eax
push ebx
jmp short loc_58529c
loc_585294:
lea eax, [ebx + esi*8]
lea ecx, [eax - 8]
push ecx
push eax
loc_58529c:
push edx
call near ptr _Z21LineRadarBoxCollisionR9CVector2DRKS_S2_
add esp, 0Ch
cmp eax, -1
jne short loc_5852b1
dec esi
cmp esi, edi
jge short loc_585285
jmp short loc_5852b5
loc_5852b1:
mov dword ptr [esp + 018h], eax
loc_5852b5:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 018h]
fld dword ptr [edx]
mov ecx, dword ptr [esp + 028h]
fld dword ptr [edx + 4]
cmp eax, ecx
je short loc_5852f7
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5852d0:
mov esi, dword ptr [esp + 010h]
inc esi
mov ecx, edx
mov dword ptr [esp + 010h], esi
mov esi, dword ptr [esp + eax*8 + 038h]
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + eax*8 + 03Ch]
add edx, 8
inc eax
mov dword ptr [ecx + 4], esi
mov ecx, dword ptr [esp + 028h]
and eax, 3
cmp eax, ecx
jne short loc_5852d0
loc_5852f7:
mov eax, dword ptr [ebp + 8]
fxch st(1)
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [eax + ecx*8]
fstp dword ptr [eax + ecx*8 + 4]
loc_585307:
inc dword ptr [esp + 010h]
loc_58530b:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 02Ch]
loc_585317:
add ecx, 8
cmp eax, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], ecx
jl near ptr loc_5851d8
test edi, edi
jne near ptr loc_5853c1
fld dword ptr [ebx + 4]
fsub dword ptr [ebx + 0Ch]
fld dword ptr [ebx]
fsub dword ptr [ebx + 8]
fdivp st(1), st(0)
fld dword ptr [ebx + 4]
fsub dword ptr [ebx + 01Ch]
fld dword ptr [ebx]
fsub dword ptr [ebx + 018h]
fdivp st(1), st(0)
fstp dword ptr [esp + 02Ch]
fld st(0)
fmul dword ptr [ebx + 018h]
fsub dword ptr [ebx + 01Ch]
fxch st(1)
fmul dword ptr [ebx]
fsub dword ptr [ebx + 4]
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5853c1
fld dword ptr [esp + 02Ch]
fmul dword ptr [ebx + 8]
fsub dword ptr [ebx + 0Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ebx]
fsub dword ptr [ebx + 4]
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5853c1
mov ecx, dword ptr [ebp + 8]
mov eax, 03F800000h
mov edx, 0BF800000h
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 010h], edx
mov eax, 4
mov dword ptr [ecx + 018h], edx
mov dword ptr [ecx + 01Ch], edx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_5853c1:
mov eax, edi
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
