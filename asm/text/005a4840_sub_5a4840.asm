.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_5a4840
public loc_5a4861
public loc_5a488c
public loc_5a4897
public loc_5a48a3
.text segment byte public use32 'CODE'
sub_5a4840:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5a48a3
mov edx, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 010h]
xor ecx, ecx
loc_5a4861:
fld dword ptr [edx + ecx*4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_5a488c
movzx eax, byte ptr [ecx + esi*1]
cmp eax, ebx
je short loc_5a4897
inc ecx
cmp ecx, 8
jl short loc_5a4861
fld dword ptr [esp + 014h]
pop esi
fadd dword ptr [edx + ecx*4]
pop ebx
fstp dword ptr [edx + ecx*4]
ret
loc_5a488c:
mov byte ptr [ecx + esi*1], bl
mov dword ptr [edx + ecx*4 + 4], 0
loc_5a4897:
fld dword ptr [esp + 014h]
pop esi
fadd dword ptr [edx + ecx*4]
pop ebx
fstp dword ptr [edx + ecx*4]
loc_5a48a3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
