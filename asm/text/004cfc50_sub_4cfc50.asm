.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_4cfc50
public loc_4cfc7a
public loc_4cfca8
public loc_4cfcb1
public loc_4cfccd
public loc_4cfcd6
public loc_4cfcf1
public loc_4cfcf7
public loc_4cfd79
public loc_4cfd7b
.text segment byte public use32 'CODE'
sub_4cfc50:
sub esp, 018h
xor eax, eax
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov ebp, ecx
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 018h]
mov al, byte ptr [eax + 02Eh]
shr al, 4
test al, 1
push edi
jne short loc_4cfc7a
fmul dword ptr [esp + 02Ch]
loc_4cfc7a:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4cfd7b
mov edx, dword ptr [ebp + 010h]
mov cl, byte ptr [edx + 4]
movsx eax, word ptr [ebp + 0Ah]
shr cl, 1
test cl, 1
je short loc_4cfca8
mov ecx, dword ptr [edx + 8]
shl eax, 5
add eax, ecx
mov ecx, eax
jmp short loc_4cfcb1
loc_4cfca8:
mov ecx, dword ptr [edx + 8]
lea eax, [eax + eax*4]
lea ecx, [ecx + eax*4]
loc_4cfcb1:
movsx eax, word ptr [ebp + 8]
push ebx
mov bl, byte ptr [edx + 4]
shr bl, 1
test bl, 1
pop ebx
je short loc_4cfccd
mov edi, dword ptr [edx + 8]
shl eax, 5
add eax, edi
mov edi, eax
jmp short loc_4cfcd6
loc_4cfccd:
mov edi, dword ptr [edx + 8]
lea eax, [eax + eax*4]
lea edi, [edi + eax*4]
loc_4cfcd6:
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4cfcf1
fld dword ptr [edi + 010h]
fsub dword ptr [ebp + 0Ch]
fdiv dword ptr [edi + 010h]
jmp short loc_4cfcf7
loc_4cfcf1:
fld dword ptr ds:[fZero]
loc_4cfcf7:
mov dl, byte ptr [edx + 4]
shr dl, 1
test dl, 1
je short loc_4cfd79
fld dword ptr [edi + 014h]
mov eax, esi
fsub dword ptr [ecx + 014h]
fld dword ptr [edi + 018h]
fsub dword ptr [ecx + 018h]
fld dword ptr [edi + 01Ch]
pop edi
fsub dword ptr [ecx + 01Ch]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [ecx + 014h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 01Ch]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld st(0)
mov dword ptr [eax + 8], ecx
fmul dword ptr [esi]
fstp dword ptr [esi]
fld st(0)
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fmul dword ptr [esi + 8]
fstp dword ptr [esi + 8]
pop esi
pop ebp
add esp, 018h
ret 8
loc_4cfd79:
fstp st(0)
loc_4cfd7b:
pop edi
fstp st(0)
pop esi
pop ebp
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
