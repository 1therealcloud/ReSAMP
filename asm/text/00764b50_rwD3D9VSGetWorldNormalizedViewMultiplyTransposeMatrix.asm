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
extern unk_c9bc80:byte
public __rwD3D9VSGetWorldNormalizedViewMultiplyTransposeMatrix
public loc_764b96
public loc_764be1
public loc_764bec
public loc_764c15
public loc_764c34
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldNormalizedViewMultiplyTransposeMatrix:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 080h
mov eax, dword ptr ds:[unk_c94c70]
test eax, eax
je near ptr loc_764c15
mov ecx, dword ptr [eax + 0Ch]
and ecx, 020000h
cmp ecx, 020000h
je near ptr loc_764c15
mov edx, dword ptr [eax + 0Ch]
and edx, 3
cmp dl, 3
jne short loc_764b96
push offset unk_c9bc80
push eax
lea eax, [esp + 048h]
push eax
jmp short loc_764bec
loc_764b96:
mov ecx, dword ptr ds:[unk_c94c7c]
test ecx, ecx
jne short loc_764be1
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
loc_764be1:
push offset unk_c9bc80
push ecx
lea ecx, [esp + 048h]
push ecx
loc_764bec:
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov edx, dword ptr [ebp + 0Ch]
add esp, 0Ch
lea eax, [esp + 040h]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push edx
push eax
push ecx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [ebp + 8]
add esp, 0Ch
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
push eax
jmp short loc_764c34
loc_764c15:
mov ecx, dword ptr [ebp + 0Ch]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push ecx
push offset unk_c9bc80
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ecx, dword ptr [ebp + 8]
add esp, 0Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
loc_764c34:
mov dword ptr [esp + 044h], 03F800000h
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], 0
call near ptr _D3DXMatrixTranspose@8
mov esp, ebp
pop ebp
ret
db 090h,090h,090h
.text ends
end
