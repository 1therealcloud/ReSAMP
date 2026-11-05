.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9IdentityMatrix:byte
extern _D3D9NormalizedTransform:byte
extern _D3D9Transform:byte
extern _D3DXMatrixTranspose@8:near
extern _RwMatrixOrthoNormalize:near
extern unk_8d745c:byte
extern unk_8d746c:byte
extern unk_8d747c:byte
extern unk_8d748c:byte
extern unk_c94c70:byte
extern unk_c94c7c:byte
public __rwD3D9VSGetWorldNormalizedTransposeMatrix
public loc_764c9f
public loc_764ce8
public loc_764cf5
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldNormalizedTransposeMatrix:
push ebp
mov ebp, esp
mov ecx, dword ptr ds:[unk_c94c70]
xor edx, edx
cmp ecx, edx
push esi
je near ptr loc_764cf5
mov eax, dword ptr [ecx + 0Ch]
mov esi, eax
and esi, 020000h
cmp esi, 020000h
je short loc_764cf5
and eax, 3
cmp al, 3
jne short loc_764c9f
mov eax, dword ptr [ebp + 8]
push offset _D3D9Transform
push eax
call near ptr _D3DXMatrixTranspose@8
pop esi
pop ebp
ret
loc_764c9f:
mov eax, dword ptr ds:[unk_c94c7c]
cmp eax, edx
jne short loc_764ce8
push ecx
push offset _D3D9NormalizedTransform
call near ptr _RwMatrixOrthoNormalize
mov eax, offset _D3D9NormalizedTransform
add esp, 8
mov dword ptr ds:[unk_8d745c], 0
mov dword ptr ds:[unk_8d746c], 0
mov dword ptr ds:[unk_8d747c], 0
mov dword ptr ds:[unk_8d748c], 03F800000h
mov dword ptr ds:[unk_c94c7c], eax
loc_764ce8:
mov ecx, dword ptr [ebp + 8]
push eax
push ecx
call near ptr _D3DXMatrixTranspose@8
pop esi
pop ebp
ret
loc_764cf5:
mov eax, dword ptr [ebp + 8]
push edi
mov ecx, 010h
mov esi, offset _D3D9IdentityMatrix
mov edi, eax
rep movsd
pop edi
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 02Ch], edx
mov dword ptr [eax + 03Ch], 03F800000h
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
