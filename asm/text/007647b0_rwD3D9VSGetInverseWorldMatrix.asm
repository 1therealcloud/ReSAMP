.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9IdentityMatrix:byte
extern _D3D9InverseTransform:byte
extern _D3D9MatrixInvertOrthoNormalized:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern unk_8d73dc:byte
extern unk_8d73ec:byte
extern unk_8d73fc:byte
extern unk_8d740c:byte
extern unk_c94c70:byte
extern unk_c94c74:byte
extern unk_c94c78:byte
public __rwD3D9VSGetInverseWorldMatrix
public loc_76481e
public loc_764867
public loc_764878
.text segment byte public use32 'CODE'
__rwD3D9VSGetInverseWorldMatrix:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr ds:[unk_c94c74]
test esi, esi
push edi
jne near ptr loc_764878
mov eax, dword ptr ds:[unk_c94c70]
test eax, eax
je near ptr loc_764867
mov esi, dword ptr [eax + 0Ch]
mov ecx, esi
and ecx, 020000h
cmp ecx, 020000h
je near ptr loc_764867
mov edx, esi
push eax
and edx, 3
push offset _D3D9InverseTransform
cmp dl, 3
jne short loc_76481e
call near ptr _D3D9MatrixInvertOrthoNormalized
mov edi, dword ptr [ebp + 8]
mov esi, offset _D3D9InverseTransform
mov ecx, 010h
add esp, 8
mov dword ptr ds:[unk_c94c78], esi
mov dword ptr ds:[unk_c94c74], esi
rep movsd
pop edi
pop esi
pop ebp
ret
loc_76481e:
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov edi, dword ptr [ebp + 8]
mov esi, offset _D3D9InverseTransform
mov ecx, 010h
add esp, 8
mov dword ptr ds:[unk_8d73dc], 0
mov dword ptr ds:[unk_8d73ec], 0
mov dword ptr ds:[unk_8d73fc], 0
mov dword ptr ds:[unk_8d740c], 03F800000h
mov dword ptr ds:[unk_c94c74], esi
rep movsd
pop edi
pop esi
pop ebp
ret
loc_764867:
mov esi, offset _D3D9IdentityMatrix
mov dword ptr ds:[unk_c94c78], esi
mov dword ptr ds:[unk_c94c74], esi
loc_764878:
mov edi, dword ptr [ebp + 8]
mov ecx, 010h
rep movsd
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
