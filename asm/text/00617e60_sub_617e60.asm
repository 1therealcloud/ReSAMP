.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:near
extern unk_858ef0:byte
extern unk_863e18:byte
public sub_617e60
public loc_617f1a
.text segment byte public use32 'CODE'
sub_617e60:
sub esp, 024h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
lea ecx, [eax + 06Ch]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
add eax, 03Ch
push eax
mov dword ptr [esp + 018h], edx
lea edx, [esi + 020h]
push edx
lea eax, [esp + 024h]
push eax
mov dword ptr [esp + 024h], ecx
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 02Ch]
push edx
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esi + 048h]
lea eax, [esp + 018h]
fsub dword ptr [esp + 024h]
push eax
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 04Ch]
push ecx
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 024h]
fld dword ptr [esi + 050h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 028h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 03Ch]
add esp, 01Ch
fmul dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858ef0]
fnstsw ax
test ah, 1
jne short loc_617f1a
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_617f1a
mov al, 1
pop esi
add esp, 024h
ret
loc_617f1a:
xor al, al
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
