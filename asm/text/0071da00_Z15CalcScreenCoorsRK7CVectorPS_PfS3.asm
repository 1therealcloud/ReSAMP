.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern fVehicleLODDistance:byte
extern unk_b6fa2c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z15CalcScreenCoorsRK7CVectorPS_PfS3_
public loc_71daa9
.text segment byte public use32 'CODE'
_Z15CalcScreenCoorsRK7CVectorPS_PfS3_:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push esi
push eax
lea ecx, [esp + 8]
push offset unk_b6fa2c
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov esi, dword ptr [eax]
mov ecx, dword ptr [esp + 024h]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[fOne]
add esp, 0Ch
pop esi
fnstsw ax
test ah, 041h
jne short loc_71daa9
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 018h]
fdiv dword ptr [ecx + 8]
fild dword ptr ds:[unk_c17044]
fmul st(0), st(1)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fild dword ptr ds:[unk_c17048]
fmul st(0), st(1)
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 01Ch]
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
add esp, 0Ch
ret
loc_71daa9:
xor al, al
add esp, 0Ch
ret
db 090h
.text ends
end
