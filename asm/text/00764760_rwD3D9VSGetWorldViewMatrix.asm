.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c94c70:byte
extern unk_c9bc80:byte
public __rwD3D9VSGetWorldViewMatrix
public loc_764793
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldViewMatrix:
mov eax, dword ptr ds:[unk_c94c70]
push esi
push edi
xor edi, edi
cmp eax, edi
je short loc_764793
mov esi, dword ptr [esp + 0Ch]
push offset unk_c9bc80
push eax
push esi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 03Ch], 03F800000h
pop edi
pop esi
ret
loc_764793:
mov edi, dword ptr [esp + 0Ch]
mov ecx, 010h
mov esi, offset unk_c9bc80
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
