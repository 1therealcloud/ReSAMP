.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9IdentityMatrix:byte
extern _D3D9InverseTransform:byte
extern _D3D9MatrixInvertOrthoNormalized:near
extern _D3DXVec3TransformCoord@12:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern unk_8d73dc:byte
extern unk_8d73ec:byte
extern unk_8d73fc:byte
extern unk_8d740c:byte
extern unk_c94c70:byte
extern unk_c94c74:byte
public __rwD3D9VSGetPointInLocalSpace
public loc_764ed4
public loc_764f1f
public loc_764f29
public loc_764f42
.text segment byte public use32 'CODE'
__rwD3D9VSGetPointInLocalSpace:
push ebp
mov ebp, esp
mov eax, dword ptr ds:[unk_c94c74]
push esi
test eax, eax
jne near ptr loc_764f42
mov eax, dword ptr ds:[unk_c94c70]
test eax, eax
je near ptr loc_764f1f
mov esi, dword ptr [eax + 0Ch]
mov ecx, esi
and ecx, 020000h
cmp ecx, 020000h
je short loc_764f1f
mov edx, esi
push eax
and edx, 3
push offset _D3D9InverseTransform
cmp dl, 3
jne short loc_764ed4
call near ptr _D3D9MatrixInvertOrthoNormalized
mov ecx, dword ptr [ebp + 0Ch]
add esp, 8
mov eax, offset _D3D9InverseTransform
mov dword ptr ds:[unk_c94c74], eax
push eax
mov eax, dword ptr [ebp + 8]
push eax
push ecx
call near ptr _D3DXVec3TransformCoord@12
pop esi
pop ebp
ret
loc_764ed4:
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov ecx, dword ptr [ebp + 0Ch]
add esp, 8
mov eax, offset _D3D9InverseTransform
mov dword ptr ds:[unk_8d73dc], 0
mov dword ptr ds:[unk_c94c74], eax
push eax
mov eax, dword ptr [ebp + 8]
mov dword ptr ds:[unk_8d73ec], 0
push eax
push ecx
mov dword ptr ds:[unk_8d73fc], 0
mov dword ptr ds:[unk_8d740c], 03F800000h
call near ptr _D3DXVec3TransformCoord@12
pop esi
pop ebp
ret
loc_764f1f:
mov dword ptr ds:[unk_c94c74], offset _D3D9IdentityMatrix
loc_764f29:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
pop esi
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
pop ebp
ret
loc_764f42:
cmp eax, offset _D3D9IdentityMatrix
je short loc_764f29
mov ecx, dword ptr [ebp + 0Ch]
push eax
mov eax, dword ptr [ebp + 8]
push eax
push ecx
call near ptr _D3DXVec3TransformCoord@12
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
