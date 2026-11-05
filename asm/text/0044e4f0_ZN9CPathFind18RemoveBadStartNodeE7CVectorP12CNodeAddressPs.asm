.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern fZero:byte
public _ZN9CPathFind18RemoveBadStartNodeE7CVectorP12CNodeAddressPs
public loc_44e5f0
public loc_44e605
public loc_44e607
.text segment byte public use32 'CODE'
_ZN9CPathFind18RemoveBadStartNodeE7CVectorP12CNodeAddressPs:
mov eax, dword ptr [esp + 014h]
sub esp, 028h
cmp word ptr [eax], 2
jl near ptr loc_44e607
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [edx]
push esi
movzx esi, ax
push edi
mov edi, dword ptr [ecx + esi*4 + 0804h]
test edi, edi
je near ptr loc_44e605
mov edx, dword ptr [edx + 4]
movzx esi, dx
mov edi, dword ptr [ecx + esi*4 + 0804h]
test edi, edi
je near ptr loc_44e605
mov dword ptr [esp + 8], eax
mov esi, dword ptr [esp + 8]
shr esi, 010h
imul esi, esi, 01Ch
movzx eax, ax
mov edi, dword ptr [ecx + eax*4 + 0804h]
mov eax, edx
add esi, edi
mov edi, eax
shr edi, 010h
imul edi, edi, 01Ch
movzx edx, ax
push ebx
push ebp
mov ebp, dword ptr [ecx + edx*4 + 0804h]
mov dword ptr [esp + 010h], eax
lea eax, [esp + 014h]
add edi, ebp
push eax
mov ecx, edi
call near ptr CPathNode__GetCoors
lea ecx, [esp + 020h]
push ecx
mov ecx, esi
mov ebx, eax
call near ptr CPathNode__GetCoors
lea edx, [esp + 02Ch]
push edx
mov ecx, edi
mov ebp, eax
call near ptr CPathNode__GetCoors
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
lea eax, [esp + 02Ch]
push eax
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr CPathNode__GetCoors
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fmul dword ptr [esp + 010h]
fld dword ptr [ebx]
fsub dword ptr [esp + 03Ch]
fld dword ptr [ebp]
pop ebp
fsub dword ptr [esp + 038h]
pop ebx
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_44e605
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
xor eax, eax
mov ax, word ptr [ecx]
lea ecx, [eax - 1]
xor eax, eax
test cx, cx
mov word ptr [edx], cx
jle short loc_44e605
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44e5f0:
mov esi, dword ptr [esp + 040h]
movsx ecx, ax
lea ecx, [esi + ecx*4]
mov esi, dword ptr [ecx + 4]
inc eax
mov dword ptr [ecx], esi
cmp ax, word ptr [edx]
jl short loc_44e5f0
loc_44e605:
pop edi
pop esi
loc_44e607:
add esp, 028h
ret 014h
db 090h,090h,090h
.text ends
end
