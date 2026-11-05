.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern g_fxMan:byte
extern unk_85a77c:byte
extern unk_85a780:byte
extern unk_85a784:byte
public sub_4a1660
.text segment byte public use32 'CODE'
sub_4a1660:
sub esp, 018h
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
fld dword ptr [edi + 4]
lea eax, [esp + 8]
fmul dword ptr ds:[unk_85a784]
push eax
lea ecx, [esp + 0Ch]
push ecx
fld dword ptr [edi + 8]
fmul dword ptr ds:[unk_85a780]
fsubp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [edi + 8]
fmul dword ptr ds:[unk_85a77c]
fld dword ptr [edi]
fmul dword ptr ds:[unk_85a784]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [edi]
fmul dword ptr ds:[unk_85a780]
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_85a77c]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 018h]
add esp, 8
fmul dword ptr [edi + 4]
mov ecx, offset g_fxMan
fld dword ptr [esp + 0Ch]
fmul dword ptr [edi + 8]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr [edi + 8]
fld dword ptr [esp + 010h]
fmul dword ptr [edi]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [edi]
fld dword ptr [esp + 8]
fmul dword ptr [edi + 4]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov edx, dword ptr [esp + 8]
mov esi, eax
mov dword ptr [esi], edx
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 8], ecx
mov edx, dword ptr [edi]
mov dword ptr [esi + 010h], edx
mov eax, dword ptr [edi + 4]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 014h], eax
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 024h], eax
xor eax, eax
push esi
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 038h], eax
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
push esi
push 1
push edx
push eax
call near ptr _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 014h
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop edi
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
