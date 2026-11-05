.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9NormalizedTransform:byte
extern _D3DXMatrixTranspose@8:near
extern _RwMatrixOrthoNormalize:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_8d745c:byte
extern unk_8d746c:byte
extern unk_8d747c:byte
extern unk_8d748c:byte
extern unk_c94c70:byte
extern unk_c94c7c:byte
public __rwD3D9VSGetWorldNormalizedMultiplyTransposeMatrix
public loc_764abb
public loc_764b06
public loc_764b1d
public loc_764b21
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldNormalizedMultiplyTransposeMatrix:
push ebp
mov ebp, esp
sub esp, 040h
mov eax, dword ptr ds:[unk_c94c70]
push esi
test eax, eax
je near ptr loc_764b1d
mov ecx, dword ptr [eax + 0Ch]
and ecx, 020000h
cmp ecx, 020000h
je near ptr loc_764b1d
mov edx, dword ptr [eax + 0Ch]
and edx, 3
cmp dl, 3
jne short loc_764abb
mov ecx, dword ptr [ebp + 0Ch]
lea edx, [ebp - 040h]
push ecx
push eax
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
lea edx, [ebp - 040h]
push edx
jmp short loc_764b21
loc_764abb:
mov ecx, dword ptr ds:[unk_c94c7c]
test ecx, ecx
jne short loc_764b06
push eax
push offset _D3D9NormalizedTransform
call near ptr _RwMatrixOrthoNormalize
mov ecx, offset _D3D9NormalizedTransform
add esp, 8
mov dword ptr ds:[unk_8d745c], 0
mov dword ptr ds:[unk_8d746c], 0
mov dword ptr ds:[unk_8d747c], 0
mov dword ptr ds:[unk_8d748c], 03F800000h
mov dword ptr ds:[unk_c94c7c], ecx
loc_764b06:
mov eax, dword ptr [ebp + 0Ch]
push eax
push ecx
lea ecx, [ebp - 040h]
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
lea edx, [ebp - 040h]
push edx
jmp short loc_764b21
loc_764b1d:
mov eax, dword ptr [ebp + 0Ch]
push eax
loc_764b21:
mov esi, dword ptr [ebp + 8]
push esi
call near ptr _D3DXMatrixTranspose@8
mov dword ptr [esi + 030h], 0
mov dword ptr [esi + 034h], 0
mov dword ptr [esi + 038h], 0
mov dword ptr [esi + 03Ch], 03F800000h
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
