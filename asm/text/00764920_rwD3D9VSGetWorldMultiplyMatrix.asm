.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c94c70:byte
public __rwD3D9VSGetWorldMultiplyMatrix
public loc_76493d
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldMultiplyMatrix:
mov eax, dword ptr ds:[unk_c94c70]
test eax, eax
je short loc_76493d
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push ecx
push eax
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
ret
loc_76493d:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, 010h
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
