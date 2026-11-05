.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern unk_858b8c:byte
public _ZN10Interior_c13GetTileCentreEffP5RwV3d
.text segment byte public use32 'CODE'
_ZN10Interior_c13GetTileCentreEffP5RwV3d:
push ecx
mov eax, dword ptr [ecx + 014h]
movzx edx, byte ptr [eax + 2]
mov eax, dword ptr [esp + 010h]
neg edx
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
add ecx, 018h
push ecx
fild dword ptr [esp + 4]
push 1
push eax
push eax
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [eax]
mov edx, dword ptr [ecx - 4]
movzx edx, byte ptr [edx + 3]
neg edx
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 4]
mov edx, dword ptr [ecx - 4]
movzx edx, byte ptr [edx + 4]
neg edx
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 8]
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 014h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
