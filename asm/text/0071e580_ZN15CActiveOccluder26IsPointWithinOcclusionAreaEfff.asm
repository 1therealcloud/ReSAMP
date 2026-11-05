.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
public loc_71e590
public loc_71e5b8
public loc_71e5be
.text segment byte public use32 'CODE'
_ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff:
push esi
movsx esi, byte ptr [ecx + 07Ah]
xor edx, edx
test esi, esi
jle short loc_71e5b8
add ecx, 4
mov edi, edi
loc_71e590:
fld dword ptr [esp + 8]
fsub dword ptr [ecx - 4]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_71e5be
inc edx
add ecx, 014h
cmp edx, esi
jl short loc_71e590
loc_71e5b8:
mov al, 1
pop esi
ret 0Ch
loc_71e5be:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
