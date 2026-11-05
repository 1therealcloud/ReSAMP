.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
public _ZN9CPathFind17IsWaterNodeNearbyE7CVectorf
public loc_450df1
public loc_450e06
public loc_450e5d
public loc_450e65
public loc_450e7a
.text segment byte public use32 'CODE'
_ZN9CPathFind17IsWaterNodeNearbyE7CVectorf:
sub esp, 010h
push ebx
push ebp
push esi
push edi
xor ebp, ebp
lea edi, [ecx + 0804h]
mov bl, 080h
loc_450df1:
mov eax, dword ptr [edi]
test eax, eax
je short loc_450e65
mov esi, dword ptr [edi + 08C0h]
xor edx, edx
test esi, esi
jle short loc_450e65
lea ecx, [eax + 8]
loc_450e06:
test byte ptr [ecx + 010h], bl
je short loc_450e5d
movsx eax, word ptr [ecx]
mov dword ptr [esp + 010h], eax
movsx eax, word ptr [ecx + 2]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 024h]
fsub st(0), st(2)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jnp short loc_450e7a
loc_450e5d:
inc edx
add ecx, 01Ch
cmp edx, esi
jl short loc_450e06
loc_450e65:
inc ebp
add edi, 4
cmp ebp, 040h
jl short loc_450df1
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret 010h
loc_450e7a:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
