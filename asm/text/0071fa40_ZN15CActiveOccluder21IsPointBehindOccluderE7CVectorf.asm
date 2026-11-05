.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
public loc_71fa60
public loc_71fa86
public loc_71fac3
public loc_71facb
public loc_71facd
.text segment byte public use32 'CODE'
_ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf:
push ebx
push esi
push edi
movsx edi, byte ptr [ecx + 07Bh]
xor esi, esi
test edi, edi
jle short loc_71fac3
mov ebx, dword ptr ds:[unk_b6f03c]
lea edx, [ecx + 0A0h]
add ecx, 080h
nop
loc_71fa60:
test ebx, ebx
fld dword ptr [esp + 014h]
fmul dword ptr [ecx]
lea eax, [ebx + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [ecx - 4]
faddp st(1), st(0)
fsub dword ptr [edx]
jne short loc_71fa86
mov eax, offset unk_b6f02c
loc_71fa86:
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 4]
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx - 4]
faddp st(1), st(0)
fsub dword ptr [edx]
fmul st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_71facb
fabs
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_71facd
inc esi
add edx, 4
add ecx, 0Ch
cmp esi, edi
jl short loc_71fa60
loc_71fac3:
pop edi
pop esi
mov al, 1
pop ebx
ret 010h
loc_71facb:
fstp st(0)
loc_71facd:
pop edi
pop esi
xor al, al
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
