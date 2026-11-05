.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_71e080
public loc_71e09a
public loc_71e0b0
public loc_71e0c0
public loc_71e112
public loc_71e11a
public loc_71e121
.text segment byte public use32 'CODE'
sub_71e080:
mov edx, dword ptr [esp + 4]
mov al, byte ptr [edx + 07Ah]
test al, al
jne short loc_71e09a
mov ecx, dword ptr [esp + 8]
mov dl, byte ptr [ecx + 07Ah]
xor eax, eax
test dl, dl
sete al
ret
loc_71e09a:
push ebx
push ebp
movsx ebp, al
push esi
xor ebx, ebx
test ebp, ebp
push edi
jle short loc_71e11a
mov eax, dword ptr [esp + 018h]
movsx edi, byte ptr [eax + 07Ah]
nop
loc_71e0b0:
xor esi, esi
test edi, edi
jle short loc_71e112
mov ecx, dword ptr [esp + 018h]
add ecx, 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_71e0c0:
fld dword ptr [edx]
fsub dword ptr [ecx - 4]
fmul dword ptr [ecx + 8]
fld dword ptr [edx + 4]
fsub dword ptr [ecx]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71e121
fld dword ptr [edx + 8]
fmul dword ptr [edx + 010h]
fadd dword ptr [edx]
fsub dword ptr [ecx - 4]
fmul dword ptr [ecx + 8]
fld dword ptr [edx + 0Ch]
fmul dword ptr [edx + 010h]
fadd dword ptr [edx + 4]
fsub dword ptr [ecx]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71e121
inc esi
add ecx, 014h
cmp esi, edi
jl short loc_71e0c0
loc_71e112:
inc ebx
add edx, 014h
cmp ebx, ebp
jl short loc_71e0b0
loc_71e11a:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_71e121:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
