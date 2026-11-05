.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwMatrixScaleP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CEntity9PreRenderEv:near
extern _ZN7CObject12DoBurnEffectEv:near
extern _ZN7CObject29GetLightingFromCollisionBelowEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern fOne:byte
extern unk_858c54:byte
extern unk_858f10:byte
public _ZN7CObject9PreRenderEv
public loc_59fd67
public loc_59fd7c
public loc_59fdd2
public loc_59fdfa
public loc_59fe07
public loc_59fe2a
public loc_59fe61
public loc_59fe69
public loc_59fead
public loc_59fec8
public loc_59fedb
.text segment byte public use32 'CODE'
_ZN7CObject9PreRenderEv:
sub esp, 010h
push esi
mov esi, ecx
test dword ptr [esi + 0140h], 0800000h
je short loc_59fd67
call near ptr _ZN7CObject29GetLightingFromCollisionBelowEv
loc_59fd67:
mov eax, dword ptr [esi + 0174h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jbe short loc_59fd7c
mov ecx, esi
call near ptr _ZN7CObject12DoBurnEffectEv
loc_59fd7c:
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne short loc_59fdd2
mov al, byte ptr [esi + 0149h]
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov cl, al
and cl, 0Fh
movzx edx, cl
mov dword ptr [esp + 4], edx
shr al, 4
movzx eax, al
fild dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
fmul dword ptr ds:[unk_858f10]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fmulp st(1), st(0)
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esi + 012Ch]
fstp st(0)
loc_59fdd2:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_59fe07
cmp byte ptr [eax], 2
jne short loc_59fe07
test dword ptr [esi + 0140h], 0400000h
je short loc_59fe07
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
sub eax, 010h
jns short loc_59fdfa
xor eax, eax
loc_59fdfa:
mov ecx, dword ptr [esi + 018h]
push eax
push ecx
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
add esp, 8
loc_59fe07:
mov ecx, esi
call near ptr _ZN7CEntity9PreRenderEv
cmp dword ptr [esi + 015Ch], 03F800000h
jne short loc_59fe2a
test dword ptr [esi + 0140h], 020000h
je near ptr loc_59fec8
loc_59fe2a:
mov edx, dword ptr [esi + 015Ch]
mov eax, edx
push ebx
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 018h]
test eax, eax
mov ecx, edx
push edi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 018h], ecx
mov edi, dword ptr [eax + 4]
lea ebx, [edi + 010h]
je short loc_59fe69
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [edi + 010h]
push eax
je short loc_59fe61
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_59fe69
loc_59fe61:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_59fe69:
push 1
lea edx, [esp + 014h]
push edx
push ebx
call near ptr _Z13RwMatrixScaleP11RwMatrixTagPK5RwV3d15RwOpCombineType
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ebx, dword ptr [esi + 0140h]
or ebx, 020000h
mov ecx, ebx
mov eax, ebx
shr eax, 011h
and eax, 1
add esp, 010h
test eax, eax
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
mov dword ptr [esi + 0140h], ebx
jge short loc_59fead
fadd dword ptr ds:[unk_858c54]
loc_59fead:
fcomp dword ptr ds:[fOne]
pop edi
pop ebx
fnstsw ax
test ah, 044h
jp short loc_59fec8
and ecx, 0FFFDFFFFh
mov dword ptr [esi + 0140h], ecx
loc_59fec8:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_59fedb
cmp byte ptr [eax], 2
jne short loc_59fedb
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
loc_59fedb:
pop esi
add esp, 010h
ret
.text ends
end
