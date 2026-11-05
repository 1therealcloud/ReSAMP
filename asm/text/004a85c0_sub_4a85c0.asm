.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858b8c:byte
extern unk_859aa0:byte
public sub_4a85c0
public loc_4a85e2
public loc_4a8600
public loc_4a8626
public loc_4a862a
public loc_4a8649
public loc_4a8685
public loc_4a8692
public loc_4a86a0
public loc_4a8715
public loc_4a8724
public loc_4a8732
public loc_4a874b
public loc_4a877e
public loc_4a8784
public loc_4a87b8
.text segment byte public use32 'CODE'
sub_4a85c0:
mov al, byte ptr [ecx + 5]
fld dword ptr ds:[fZero]
cmp al, 1
jne short loc_4a85e2
mov eax, dword ptr [ecx + 0Ch]
fstp st(0)
mov ecx, dword ptr [esp + 4]
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + ecx*4]
fmul dword ptr [edx]
ret 0Ch
loc_4a85e2:
fld dword ptr [esp + 8]
push ebx
fsub dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 8]
push ebp
push esi
movsx esi, al
xor edx, edx
test esi, esi
push edi
jle short loc_4a8626
mov ebp, dword ptr [ecx + 8]
mov edi, ebp
loc_4a8600:
movzx eax, word ptr [edi]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859aa0]
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4a8649
inc edx
fstp st(0)
add edi, 2
cmp edx, esi
jl short loc_4a8600
loc_4a8626:
fld dword ptr [esp + 018h]
loc_4a862a:
cmp edx, esi
jne short loc_4a8692
mov ecx, dword ptr [ecx + 0Ch]
fstp st(0)
mov eax, dword ptr [ecx + ebx*4]
fstp st(0)
pop edi
fstp st(0)
fld dword ptr [esp + 018h]
pop esi
fmul dword ptr [eax + edx*4 - 4]
pop ebp
pop ebx
ret 0Ch
loc_4a8649:
test edx, edx
jle short loc_4a8685
movzx eax, word ptr [ebp + edx*2 - 2]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + ebx*4]
fild dword ptr [esp + 014h]
lea eax, [eax + edx*4]
fmul dword ptr ds:[unk_859aa0]
fld st(2)
fsub st(0), st(1)
fxch st(2)
fsub st(0), st(1)
fdivp st(2), st(0)
fld dword ptr [eax]
fsub dword ptr [eax - 4]
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [eax - 4]
fxch st(1)
fstp st(0)
jmp short loc_4a862a
loc_4a8685:
mov eax, dword ptr [ecx + 0Ch]
fstp st(0)
mov eax, dword ptr [eax + ebx*4]
fld dword ptr [eax + edx*4]
jmp short loc_4a862a
loc_4a8692:
jge near ptr loc_4a8784
mov eax, dword ptr [ecx + 8]
lea edi, [eax + edx*2]
mov edi, edi
loc_4a86a0:
movzx eax, word ptr [edi]
mov dword ptr [esp + 01Ch], eax
movzx eax, word ptr [edi - 2]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_859aa0]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859aa0]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jnp short loc_4a8732
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_4a8715
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + ebx*4]
fld dword ptr [eax + edx*4]
lea eax, [eax + edx*4]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fld dword ptr [esp + 01Ch]
fsub st(0), st(3)
fmulp st(1), st(0)
faddp st(3), st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fld dword ptr [eax]
jmp short loc_4a8724
loc_4a8715:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je short loc_4a874b
loc_4a8724:
inc edx
add edi, 2
cmp edx, esi
jl near ptr loc_4a86a0
jmp short loc_4a8784
loc_4a8732:
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + ebx*4]
fld dword ptr [eax + edx*4]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fld dword ptr [esp + 01Ch]
jmp short loc_4a877e
loc_4a874b:
fld dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 0Ch]
fsub dword ptr [esp + 014h]
mov eax, dword ptr [eax + ebx*4]
fld dword ptr [esp + 01Ch]
lea eax, [eax + edx*4]
fsub dword ptr [esp + 014h]
fdivp st(1), st(0)
fld dword ptr [eax]
fsub dword ptr [eax - 4]
fmulp st(1), st(0)
fadd dword ptr [eax - 4]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fld dword ptr [esp + 018h]
loc_4a877e:
fsub st(0), st(3)
fmulp st(1), st(0)
faddp st(3), st(0)
loc_4a8784:
cmp edx, esi
jne short loc_4a87b8
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + ebx*4]
fld dword ptr [eax + edx*4 - 4]
mov ecx, dword ptr [ecx + 8]
movzx edx, word ptr [ecx + edx*2 - 2]
fsub st(0), st(1)
mov dword ptr [esp + 018h], edx
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859aa0]
fsub st(0), st(3)
fmulp st(1), st(0)
faddp st(3), st(0)
loc_4a87b8:
pop edi
fstp st(0)
pop esi
fstp st(0)
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
