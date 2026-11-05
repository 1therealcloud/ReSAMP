.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw12ms_fFarClipZE:byte
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern _cameraMinVisibleCoord:byte
extern fOne:byte
extern fVehicleLODDistance:byte
extern unk_b6fa2c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
public loc_70ce91
public loc_70cea7
public loc_70cead
.text segment byte public use32 'CODE'
_ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:
sub esp, 014h
mov eax, dword ptr ds:[_cameraMinVisibleCoord]
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_ZN5CDraw12ms_fFarClipZE]
push esi
push edx
mov dword ptr [esp + 8], eax
lea eax, [esp + 010h]
push offset unk_b6fa2c
push eax
mov dword ptr [esp + 014h], ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 010h]
mov esi, dword ptr [eax]
fadd dword ptr ds:[fOne]
mov ecx, dword ptr [esp + 02Ch]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fcomp dword ptr [ecx + 8]
add esp, 0Ch
pop esi
fnstsw ax
test ah, 5
jnp short loc_70ce91
mov al, byte ptr [esp + 02Ch]
test al, al
jne short loc_70cea7
loc_70ce91:
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp short loc_70cead
mov al, byte ptr [esp + 028h]
test al, al
je short loc_70cead
loc_70cea7:
xor al, al
add esp, 014h
ret
loc_70cead:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 020h]
fdiv dword ptr [ecx + 8]
fild dword ptr ds:[unk_c17044]
fmul st(0), st(1)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fild dword ptr ds:[unk_c17048]
fmul st(0), st(1)
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17044]
fmul st(0), st(1)
fstp dword ptr [eax]
fild dword ptr ds:[unk_c17048]
fmul st(0), st(1)
fstp dword ptr [ecx]
fstp st(0)
fld dword ptr [eax]
fdiv dword ptr ds:[_ZN5CDraw7ms_fFOVE]
fmul dword ptr ds:[fVehicleLODDistance]
fstp dword ptr [eax]
mov al, 1
fld dword ptr [ecx]
fdiv dword ptr ds:[_ZN5CDraw7ms_fFOVE]
fmul dword ptr ds:[fVehicleLODDistance]
fstp dword ptr [ecx]
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
