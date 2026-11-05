.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9IdentityMatrix:byte
extern _D3D9InverseNormalizedTransform:byte
extern _D3D9InverseTransform:byte
extern _D3D9MatrixInvertOrthoNormalized:near
extern _D3DXVec3TransformNormal@12:near
extern _RwMatrixOrthoNormalize:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern unk_8d73dc:byte
extern unk_8d73ec:byte
extern unk_8d73fc:byte
extern unk_8d740c:byte
extern unk_8d741c:byte
extern unk_8d742c:byte
extern unk_8d743c:byte
extern unk_8d744c:byte
extern unk_c94c70:byte
extern unk_c94c74:byte
extern unk_c94c78:byte
public __rwD3D9VSGetNormalInLocalSpace
public loc_764d89
public loc_764d8e
public loc_764da9
public loc_764ded
public loc_764e3d
public loc_764e4c
.text segment byte public use32 'CODE'
__rwD3D9VSGetNormalInLocalSpace:
push ebp
mov ebp, esp
mov eax, dword ptr ds:[unk_c94c78]
test eax, eax
jne short loc_764d8e
mov ecx, dword ptr ds:[unk_c94c70]
test ecx, ecx
je near ptr loc_764e3d
mov eax, dword ptr [ecx + 0Ch]
mov edx, eax
and edx, 020000h
cmp edx, 020000h
je near ptr loc_764e3d
and eax, 3
cmp al, 3
mov eax, dword ptr ds:[unk_c94c74]
jne short loc_764da9
test eax, eax
jne short loc_764d89
push ecx
push offset _D3D9InverseTransform
call near ptr _D3D9MatrixInvertOrthoNormalized
mov eax, offset _D3D9InverseTransform
add esp, 8
mov dword ptr ds:[unk_c94c74], eax
loc_764d89:
mov dword ptr ds:[unk_c94c78], eax
loc_764d8e:
cmp eax, offset _D3D9IdentityMatrix
je near ptr loc_764e4c
mov ecx, dword ptr [ebp + 0Ch]
push eax
mov eax, dword ptr [ebp + 8]
push eax
push ecx
call near ptr _D3DXVec3TransformNormal@12
pop ebp
ret
loc_764da9:
test eax, eax
jne short loc_764ded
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
loc_764ded:
push eax
push offset _D3D9InverseNormalizedTransform
call near ptr _RwMatrixOrthoNormalize
mov ecx, dword ptr [ebp + 0Ch]
add esp, 8
mov eax, offset _D3D9InverseNormalizedTransform
mov dword ptr ds:[unk_8d741c], 0
mov dword ptr ds:[unk_c94c78], eax
push eax
mov eax, dword ptr [ebp + 8]
mov dword ptr ds:[unk_8d742c], 0
push eax
push ecx
mov dword ptr ds:[unk_8d743c], 0
mov dword ptr ds:[unk_8d744c], 03F800000h
call near ptr _D3DXVec3TransformNormal@12
pop ebp
ret
loc_764e3d:
mov eax, offset _D3D9IdentityMatrix
mov dword ptr ds:[unk_c94c74], eax
mov dword ptr ds:[unk_c94c78], eax
loc_764e4c:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
