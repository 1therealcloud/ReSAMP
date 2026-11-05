.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CVector9NormalizeEv:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_858b90:byte
public sub_4100e0
public loc_4101b4
public loc_4101be
public loc_410272
public loc_4102e1
.text segment byte public use32 'CODE'
sub_4100e0:
sub esp, 020h
push esi
mov esi, dword ptr [esp + 028h]
fld dword ptr [esi]
push edi
fsub dword ptr [ecx]
mov edi, dword ptr [esp + 030h]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 8], eax
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
lea ecx, [esp + 010h]
fstp dword ptr [esp + 024h]
fld dword ptr [edi]
fsub dword ptr [esi]
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 4]
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 8]
fsub dword ptr [esi + 8]
fst dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 0Ch]
call near ptr _ZN7CVector9NormalizeEv
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
fmul dword ptr ds:[unk_858b90]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4101be
fstp st(0)
fstp st(0)
loc_4101b4:
pop edi
xor al, al
pop esi
add esp, 020h
ret 010h
loc_4101be:
fsqrt
fld st(0)
fsub st(0), st(2)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fchs
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_4101b4
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4101b4
mov eax, dword ptr [edi]
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 038h]
fcomp dword ptr [esp + 0Ch]
mov edx, ecx
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 4]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [edi + 8]
mov edi, dword ptr [esp + 018h]
mov dword ptr [edx + 8], eax
fnstsw ax
mov edx, dword ptr [esp + 014h]
test ah, 5
push ebx
jp short loc_410272
mov ebx, dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
mov eax, ecx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edi
fmul dword ptr [ecx]
fst dword ptr [ecx]
fld dword ptr [esp + 030h]
fmul dword ptr [ecx + 4]
fst dword ptr [ecx + 4]
fld dword ptr [esp + 030h]
fmul dword ptr [ecx + 8]
fst dword ptr [esp + 030h]
fstp dword ptr [ecx + 8]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [ecx]
fadd dword ptr [esi + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 030h]
fadd dword ptr [esi + 8]
fstp dword ptr [ecx + 8]
loc_410272:
mov ecx, dword ptr [esp + 038h]
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
push ebp
mov eax, esi
mov ebp, dword ptr [eax]
mov ebx, ecx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [eax + 4]
mov dword ptr [ebx + 4], ebp
mov eax, dword ptr [eax + 8]
mov dword ptr [ebx + 8], eax
fnstsw ax
pop ebp
test ah, 041h
jne short loc_4102e1
mov ebx, dword ptr [esp + 014h]
fld dword ptr [esp + 034h]
mov eax, ecx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edi
fmul dword ptr [ecx]
fst dword ptr [ecx]
fld dword ptr [esp + 034h]
fmul dword ptr [ecx + 4]
fst dword ptr [ecx + 4]
fld dword ptr [esp + 034h]
fmul dword ptr [ecx + 8]
fst dword ptr [esp + 030h]
fstp dword ptr [ecx + 8]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [ecx]
fadd dword ptr [esi + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 030h]
fadd dword ptr [esi + 8]
fstp dword ptr [ecx + 8]
loc_4102e1:
pop ebx
pop edi
mov al, 1
pop esi
add esp, 020h
ret 010h
db 090h,090h,090h,090h
.text ends
end
