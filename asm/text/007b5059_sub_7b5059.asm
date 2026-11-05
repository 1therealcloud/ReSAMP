.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_8827e0:byte
public sub_7b5059
public loc_7b50b8
public loc_7b50db
public loc_7b50f2
public loc_7b517d
.text segment byte public use32 'CODE'
sub_7b5059:
push ebp
mov ebp, esp
sub esp, 014h
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx]
fadd dword ptr [ecx + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_7b50b8
fadd dword ptr ds:[fOne]
mov eax, dword ptr [ebp + 8]
fsqrt
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fstp dword ptr [eax + 0Ch]
fdivr dword ptr ds:[unk_858c84]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 024h]
fmul st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [ecx + 020h]
fsub dword ptr [ecx + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 010h]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
jmp near ptr loc_7b517d
loc_7b50b8:
mov eax, dword ptr [ecx + 014h]
fstp st(0)
fld dword ptr [ecx]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ecx + 028h]
fst dword ptr [ebp - 014h]
fcomp dword ptr [ebp - 010h]
push ebx
mov dword ptr [ebp - 0Ch], eax
push esi
xor ebx, ebx
fnstsw ax
push edi
test ah, 1
je short loc_7b50db
inc ebx
loc_7b50db:
fld dword ptr [ebp + ebx*4 - 014h]
mov dword ptr [ebp + 0Ch], ebx
fcomp dword ptr [ebp - 0Ch]
fnstsw ax
test ah, 1
je short loc_7b50f2
push 2
pop ebx
mov dword ptr [ebp + 0Ch], ebx
loc_7b50f2:
mov edx, ebx
shl edx, 2
mov edi, dword ptr [edx + unk_8827e0]
fld dword ptr [ebp + edx*1 - 014h]
mov esi, edi
shl esi, 2
fsub dword ptr [ebp + esi*1 - 014h]
mov eax, dword ptr [esi + unk_8827e0]
mov dword ptr [ebp - 4], eax
shl eax, 2
fsub dword ptr [ebp + eax*1 - 014h]
mov eax, dword ptr [ebp + 8]
add ebx, esi
mov dword ptr [ebp - 8], edi
fadd dword ptr ds:[fOne]
add edi, edx
fsqrt
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fstp dword ptr [edx + eax*1]
fdivr dword ptr ds:[unk_858c84]
fld dword ptr [ecx + ebx*4]
fadd dword ptr [ecx + edi*4]
mov ebx, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp - 4]
shl edi, 2
add ebx, edi
mov edi, dword ptr [ebp - 4]
fmul st(0), st(1)
add edx, edi
fstp dword ptr [esi + eax*1]
add esi, edi
fld dword ptr [ecx + ebx*4]
fadd dword ptr [ecx + edx*4]
mov edx, edi
mov edi, dword ptr [ebp - 8]
shl edx, 2
fmul st(0), st(1)
fstp dword ptr [edx + eax*1]
add edx, edi
fld dword ptr [ecx + esi*4]
pop edi
fsub dword ptr [ecx + edx*4]
pop esi
pop ebx
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
loc_7b517d:
fstp st(0)
leave
ret 8
.text ends
end
