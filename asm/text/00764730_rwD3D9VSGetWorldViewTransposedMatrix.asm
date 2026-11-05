.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Transform:byte
extern _D3DXMatrixMultiplyTranspose@12:near
extern _D3DXMatrixTranspose@8:near
extern unk_c94c70:byte
extern unk_c9bc80:byte
public __rwD3D9VSGetWorldViewTransposedMatrix
public loc_764751
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldViewTransposedMatrix:
push ebp
mov ebp, esp
mov eax, dword ptr ds:[unk_c94c70]
push offset unk_c9bc80
test eax, eax
je short loc_764751
mov eax, dword ptr [ebp + 8]
push offset _D3D9Transform
push eax
call near ptr _D3DXMatrixMultiplyTranspose@12
pop ebp
ret
loc_764751:
mov ecx, dword ptr [ebp + 8]
push ecx
call near ptr _D3DXMatrixTranspose@8
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
