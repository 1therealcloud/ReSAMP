.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9InverseTransform:byte
extern _D3DXVec3TransformNormal@12:near
extern _Z10_rwInvSqrtf:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern unk_8d73dc:byte
extern unk_8d73ec:byte
extern unk_8d73fc:byte
extern unk_8d740c:byte
extern unk_c94c70:byte
extern unk_c94c74:byte
public __rwD3D9VSGetRadiusInLocalSpace
public loc_764fcb
public loc_76501f
.text segment byte public use32 'CODE'
__rwD3D9VSGetRadiusInLocalSpace:
push ebp
mov ebp, esp
sub esp, 010h
mov ecx, dword ptr ds:[unk_c94c70]
test ecx, ecx
je near ptr loc_76501f
mov eax, dword ptr [ecx + 0Ch]
and eax, 3
cmp al, 3
je near ptr loc_76501f
mov eax, dword ptr ds:[unk_c94c74]
test eax, eax
jne short loc_764fcb
push ecx
push offset _D3D9InverseTransform
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, offset _D3D9InverseTransform
add esp, 8
mov dword ptr ds:[unk_8d73dc], 0
mov dword ptr ds:[unk_8d73ec], 0
mov dword ptr ds:[unk_8d73fc], 0
mov dword ptr ds:[unk_8d740c], 03F800000h
mov dword ptr ds:[unk_c94c74], eax
loc_764fcb:
lea ecx, [ebp - 010h]
push eax
lea edx, [ebp - 010h]
push ecx
push edx
mov dword ptr [ebp - 010h], 03F13CD3Ah
mov dword ptr [ebp - 0Ch], 03F13CD3Ah
mov dword ptr [ebp - 8], 03F13CD3Ah
call near ptr _D3DXVec3TransformNormal@12
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 010h]
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
push eax
call near ptr _Z10_rwInvSqrtf
mov ecx, dword ptr [ebp + 0Ch]
add esp, 4
fmul dword ptr [ebp + 8]
fstp dword ptr [ecx]
mov esp, ebp
pop ebp
ret
loc_76501f:
fld dword ptr [ebp + 8]
mov edx, dword ptr [ebp + 0Ch]
fstp dword ptr [edx]
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
