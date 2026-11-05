.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixTranspose@8:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern unk_c94c70:byte
public __rwD3D9VSGetWorldMultiplyTransposeMatrix
public loc_764998
public loc_76499d
.text segment byte public use32 'CODE'
__rwD3D9VSGetWorldMultiplyTransposeMatrix:
mov eax, dword ptr ds:[unk_c94c70]
sub esp, 040h
test eax, eax
push esi
je short loc_764998
mov ecx, dword ptr [eax + 0Ch]
and ecx, 020000h
cmp ecx, 020000h
je short loc_764998
mov edx, dword ptr [esp + 04Ch]
push edx
push eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
lea ecx, [esp + 4]
push ecx
jmp short loc_76499d
loc_764998:
mov edx, dword ptr [esp + 04Ch]
push edx
loc_76499d:
mov esi, dword ptr [esp + 04Ch]
push esi
call near ptr _D3DXMatrixTranspose@8
mov dword ptr [esi + 030h], 0
mov dword ptr [esi + 034h], 0
mov dword ptr [esi + 038h], 0
mov dword ptr [esi + 03Ch], 03F800000h
pop esi
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
