.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Transform:byte
extern _D3DXMatrixMultiply@12:near
extern _D3DXMatrixMultiplyTranspose@12:near
extern _D3DXMatrixTranspose@8:near
extern __RwD3D9D3D9ProjTransform:byte
extern unk_c94c30:byte
extern unk_c94c70:byte
extern unk_c97c64:byte
extern unk_c9bc80:byte
public __rwD3D9VSGetComposedTransformMatrix
public loc_76470a
public loc_764725
.text segment byte public use32 'CODE'
__rwD3D9VSGetComposedTransformMatrix:
push ebp
mov ebp, esp
mov eax, dword ptr ds:[unk_c97c64]
test eax, eax
jne short loc_76470a
push offset __RwD3D9D3D9ProjTransform
push offset unk_c9bc80
push offset unk_c94c30
call near ptr _D3DXMatrixMultiply@12
mov eax, offset unk_c94c30
mov dword ptr ds:[unk_c97c64], eax
loc_76470a:
mov ecx, dword ptr ds:[unk_c94c70]
push eax
test ecx, ecx
je short loc_764725
mov eax, dword ptr [ebp + 8]
push offset _D3D9Transform
push eax
call near ptr _D3DXMatrixMultiplyTranspose@12
pop ebp
ret
loc_764725:
mov ecx, dword ptr [ebp + 8]
push ecx
call near ptr _D3DXMatrixTranspose@8
pop ebp
ret
.text ends
end
