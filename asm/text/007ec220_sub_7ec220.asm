.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSqrt:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_85f0a0:byte
extern unk_864e0c:byte
extern unk_86d2a4:byte
extern unk_86d2a8:byte
extern unk_86d2ac:byte
extern unk_86d2b0:byte
extern unk_871258:byte
extern unk_874e64:byte
extern unk_874e68:byte
extern unk_874e6c:byte
extern unk_874e70:byte
extern unk_874e74:byte
extern unk_874e78:byte
extern unk_874e7c:byte
extern unk_874e80:byte
extern unk_874e84:byte
extern unk_874e88:byte
extern unk_874e8c:byte
extern unk_874e90:byte
public sub_7ec220
public loc_7ec290
public loc_7ec29a
public loc_7ec2bd
public loc_7ec2d4
public loc_7ec2ef
public loc_7ec317
public loc_7ec323
public loc_7ec341
public loc_7ec3ba
public loc_7ec466
public loc_7ec525
public loc_7ec52a
public loc_7ec544
public loc_7ec546
public loc_7ec5d2
.text segment byte public use32 'CODE'
sub_7ec220:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
mov ecx, eax
push edi
mov edx, esi
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [ecx + 8]
mov dword ptr [edx + 8], edi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_7ec2bd
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_7ec290
mov dword ptr [esp + 014h], 03F800000h
jmp short loc_7ec29a
loc_7ec290:
fld dword ptr [esp + 014h]
fchs
fstp dword ptr [esp + 014h]
loc_7ec29a:
fld dword ptr [ecx + 0Ch]
fchs
fstp dword ptr [esi + 01Ch]
fld dword ptr [ecx]
lea edi, [esi + 010h]
fchs
fstp dword ptr [edi]
fld dword ptr [ecx + 4]
fchs
fstp dword ptr [esi + 014h]
fld dword ptr [ecx + 8]
fchs
fstp dword ptr [esi + 018h]
jmp short loc_7ec2ef
loc_7ec2bd:
fcomp dword ptr ds:[fOne]
fnstsw ax
and eax, 04100h
jne short loc_7ec2d4
mov dword ptr [esp + 014h], 03F800000h
loc_7ec2d4:
mov eax, dword ptr [ecx]
lea edi, [esi + 010h]
mov edx, edi
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
loc_7ec2ef:
mov edx, dword ptr [esp + 014h]
mov ecx, edx
mov dword ptr [esp + 0Ch], edx
mov eax, ecx
and eax, 07FFFFFFFh
cmp eax, 03F800000h
jl short loc_7ec323
test ecx, ecx
jle short loc_7ec317
mov dword ptr [esi + 020h], 0
jmp near ptr loc_7ec52a
loc_7ec317:
mov dword ptr [esi + 020h], 040490FDBh
jmp near ptr loc_7ec52a
loc_7ec323:
cmp eax, 03F000000h
jge near ptr loc_7ec3ba
cmp eax, 023000000h
jg short loc_7ec341
mov dword ptr [esi + 020h], 03FC90FDBh
jmp near ptr loc_7ec52a
loc_7ec341:
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr ds:[unk_874e90]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e8c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e88]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e84]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e80]
fmul st(0), st(1)
fadd dword ptr ds:[unk_85f0a0]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul st(0), st(2)
fadd dword ptr ds:[unk_874e74]
fmul st(0), st(2)
fsub dword ptr ds:[unk_874e70]
fmul st(0), st(2)
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul dword ptr [esp + 014h]
fsubr dword ptr ds:[unk_874e6c]
fsubr dword ptr [esp + 014h]
fsubr dword ptr ds:[unk_874e68]
jmp near ptr loc_7ec525
loc_7ec3ba:
test ecx, ecx
jge near ptr loc_7ec466
fld dword ptr [esp + 014h]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr __rwSqrt
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874e90]
add esp, 4
fadd dword ptr ds:[unk_874e8c]
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e6c]
fadd st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_874e64]
jmp near ptr loc_7ec525
loc_7ec466:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr __rwSqrt
fld st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_874e90]
mov edx, dword ptr [esp + 014h]
add esp, 4
and edx, 0FFFFF000h
fadd dword ptr ds:[unk_874e8c]
mov dword ptr [esp + 010h], edx
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fsubr dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fdivp st(1), st(0)
faddp st(1), st(0)
fadd dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
loc_7ec525:
fstp dword ptr [esi + 020h]
fstp st(0)
loc_7ec52a:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_871258]
fnstsw ax
and eax, 0100h
jne short loc_7ec544
mov eax, 1
jmp short loc_7ec546
loc_7ec544:
xor eax, eax
loc_7ec546:
test eax, eax
mov dword ptr [esi + 024h], eax
jne near ptr loc_7ec5d2
fld dword ptr [esi + 020h]
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi + 0Ch]
fstp dword ptr [esi + 0Ch]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esi + 4]
fmul st(0), st(1)
fstp dword ptr [esi + 4]
fld dword ptr [esi + 8]
fmul st(0), st(1)
fstp dword ptr [esi + 8]
fld st(0)
fmul dword ptr [esi + 01Ch]
fstp dword ptr [esi + 01Ch]
fld dword ptr [edi]
fmul st(0), st(1)
fstp dword ptr [edi]
fld dword ptr [esi + 014h]
fmul st(0), st(1)
fstp dword ptr [esi + 014h]
fld dword ptr [esi + 018h]
fmul st(0), st(1)
fstp dword ptr [esi + 018h]
fstp st(0)
loc_7ec5d2:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
