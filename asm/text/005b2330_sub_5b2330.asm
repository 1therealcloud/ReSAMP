.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858c4c:byte
extern unk_8d0f80:byte
public sub_5b2330
public loc_5b2388
public loc_5b23b4
public loc_5b23b6
public loc_5b23ec
public loc_5b2401
public loc_5b2418
public loc_5b2477
.text segment byte public use32 'CODE'
sub_5b2330:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
fld dword ptr [esi]
push edi
call near ptr __ftol2
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [edx]
fld dword ptr [esi + edi*4]
mov ecx, eax
fsub dword ptr [esi + edi*4 - 010h]
shl eax, 4
fmul dword ptr ds:[unk_858c4c]
fld dword ptr [eax + esi*1 - 0Ch]
fmul dword ptr ds:[unk_858c4c]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_5b23b4
dec edi
shr edi, 2
cmp edi, ecx
mov bl, 1
jbe short loc_5b2388
lea eax, [ecx*4 - 3]
xor bl, bl
mov dword ptr [edx], eax
loc_5b2388:
fcomp dword ptr ds:[unk_8d0f80]
fnstsw ax
test ah, 041h
jp short loc_5b23b6
cmp bl, 1
jne short loc_5b23b6
mov eax, dword ptr [edx]
add eax, 4
mov dword ptr [edx], eax
dec eax
shr eax, 2
cmp eax, ecx
jbe short loc_5b23b6
lea ecx, [ecx*4 - 3]
mov dword ptr [edx], ecx
jmp short loc_5b23b6
loc_5b23b4:
fstp st(0)
loc_5b23b6:
mov ecx, dword ptr [edx]
fld dword ptr [esi + ecx*4 - 010h]
fmul dword ptr ds:[unk_858c4c]
fsubr dword ptr [esp + 018h]
fld dword ptr [esi + ecx*4]
fsub dword ptr [esi + ecx*4 - 010h]
fmul dword ptr ds:[unk_858c4c]
fdivp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5b23ec
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_5b2401
loc_5b23ec:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5b2401
fstp st(0)
fld dword ptr ds:[fZero]
loc_5b2401:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_5b2418
fstp st(0)
fld dword ptr ds:[fOne]
loc_5b2418:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul st(0), st(1)
fld st(0)
fmul st(0), st(2)
fld dword ptr [esi + ecx*4 - 4]
fld dword ptr [esi + ecx*4 + 8]
fld st(1)
fcomp dword ptr [esi + ecx*4 - 0Ch]
fnstsw ax
test ah, 044h
jnp short loc_5b2477
fld dword ptr [esi + ecx*4 + 4]
mov edx, dword ptr [esp + 010h]
fmul st(0), st(6)
fxch st(1)
pop edi
fmul st(0), st(5)
fmul dword ptr ds:[unk_858b3c]
faddp st(1), st(0)
fmul st(0), st(5)
fxch st(1)
fmul st(0), st(3)
fmul dword ptr ds:[unk_858b3c]
faddp st(1), st(0)
fmul st(0), st(4)
fxch st(1)
fmul dword ptr [esi + ecx*4 - 0Ch]
pop esi
pop ebx
faddp st(1), st(0)
fstp dword ptr [edx]
fstp st(0)
fstp st(0)
fstp st(0)
ret
loc_5b2477:
fstp st(0)
mov eax, dword ptr [esp + 010h]
fstp st(0)
pop edi
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi + ecx*4 + 4]
fsub dword ptr [esi + ecx*4 - 0Ch]
fmul st(0), st(1)
fadd dword ptr [esi + ecx*4 - 0Ch]
pop esi
pop ebx
fstp dword ptr [eax]
fstp st(0)
ret
db 090h,090h,090h,090h,090h
.text ends
end
