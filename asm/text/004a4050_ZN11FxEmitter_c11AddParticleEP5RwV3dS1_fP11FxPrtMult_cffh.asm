.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag:near
extern _ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t:near
extern __ftol2:near
extern fZero:byte
extern g_fxMan:byte
extern unk_858b8c:byte
public _ZN11FxEmitter_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cffh
public loc_4a410b
public loc_4a411a
public loc_4a41b1
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cffh:
sub esp, 070h
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 8]
push esi
xor edx, edx
mov dl, byte ptr [eax + 052h]
mov eax, dword ptr [eax + 8]
push edi
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr [eax + 0Ch]
xor esi, esi
push edx
push ecx
mov ecx, dword ptr [ebp + 4]
push esi
push esi
add ecx, 02Ch
call near ptr _ZN15FxInfoManager_c19ProcessEmissionInfoEfffhP14EmissionInfo_t
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, offset g_fxMan
mov dword ptr [esp + 014h], eax
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, offset g_fxMan
mov dword ptr [esp + 010h], eax
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebx, eax
mov edi, dword ptr [ebx + 0Ch]
or edi, 020003h
mov eax, 03F800000h
mov dword ptr [ebx + 010h], esi
mov dword ptr [ebx + 8], esi
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx + 024h], esi
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 018h], esi
mov dword ptr [ebx + 038h], esi
mov dword ptr [ebx + 034h], esi
mov dword ptr [ebx + 030h], esi
mov esi, dword ptr [esp + 084h]
mov dword ptr [ebx + 0Ch], edi
mov dword ptr [ebx + 028h], eax
mov dword ptr [ebx + 014h], eax
mov dword ptr [ebx], eax
mov ecx, 010h
mov edi, ebx
push ebx
rep movsd
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 0Ch]
add esp, 4
test eax, eax
jne short loc_4a410b
mov edi, dword ptr [esp + 010h]
mov ecx, 010h
mov esi, ebx
rep movsd
jmp short loc_4a411a
loc_4a410b:
push eax
mov eax, dword ptr [esp + 014h]
push ebx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4a411a:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, dword ptr [ebp + 4]
mov esi, eax
push esi
call near ptr _ZN10FxPrimBP_c11GetRWMatrixEP11RwMatrixTag
mov ecx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
push ecx
push esi
push edi
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 098h]
mov ecx, dword ptr [esp + 090h]
push edx
mov edx, dword ptr [esp + 090h]
push eax
mov eax, dword ptr [esp + 090h]
push ecx
push edx
push eax
push edi
lea ecx, [esp + 030h]
push ecx
mov ecx, ebp
call near ptr _ZN11FxEmitter_c14CreateParticleEP14EmissionInfo_tP11RwMatrixTagP5RwV3dfP11FxPrtMult_cfh
mov esi, eax
test esi, esi
je short loc_4a41b1
fld dword ptr [esp + 094h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4a41b1
fld dword ptr [esp + 094h]
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov byte ptr [esi + 036h], al
loc_4a41b1:
push ebx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
mov edx, dword ptr [esp + 010h]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
push edi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop edi
pop esi
pop ebp
pop ebx
add esp, 070h
ret 01Ch
.text ends
end
