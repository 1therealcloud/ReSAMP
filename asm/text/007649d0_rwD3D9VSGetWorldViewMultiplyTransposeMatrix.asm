.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixTranspose@8:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c94c70:byte
extern unk_c9bc80:byte
public __rwD3D9VSGetWorldViewMultiplyTransposeMatrix
public loc_764a27
public loc_764a46
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldViewMultiplyTransposeMatrix:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 080h
mov eax, dword ptr ds:[unk_c94c70]
test eax, eax
je short loc_764a27
mov ecx, dword ptr [eax + 0Ch]
and ecx, 020000h
cmp ecx, 020000h
je short loc_764a27
push offset unk_c9bc80
lea edx, [esp + 044h]
push eax
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov eax, dword ptr [ebp + 0Ch]
lea ecx, [esp + 04Ch]
push eax
lea edx, [esp + 010h]
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov ecx, dword ptr [ebp + 8]
add esp, 018h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
jmp short loc_764a46
loc_764a27:
mov edx, dword ptr [ebp + 0Ch]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push edx
push offset unk_c9bc80
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov edx, dword ptr [ebp + 8]
add esp, 0Ch
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push edx
loc_764a46:
mov dword ptr [esp + 044h], 03F800000h
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 014h], 0
call near ptr _D3DXMatrixTranspose@8
mov esp, ebp
pop ebp
ret
db 090h
.text ends
end
