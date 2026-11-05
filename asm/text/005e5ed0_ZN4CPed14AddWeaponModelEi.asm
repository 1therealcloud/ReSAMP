.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern aGunflash:byte
extern aMolotov_flame:byte
extern g_fxMan:byte
public _ZN4CPed14AddWeaponModelEi
public loc_5e5f19
public loc_5e5f40
public loc_5e5f4a
public loc_5e5f6a
public loc_5e6005
public loc_5e6007
.text segment byte public use32 'CODE'
_ZN4CPed14AddWeaponModelEi:
sub esp, 0Ch
push ebp
mov ebp, dword ptr [esp + 014h]
cmp ebp, -1
push esi
mov esi, ecx
je near ptr loc_5e6007
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov cl, byte ptr [eax + esi*1 + 05B5h]
test cl, cl
jne near ptr loc_5e6007
mov eax, dword ptr [esi + 04F4h]
test eax, eax
push ebx
push edi
mov edi, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
je short loc_5e5f19
push -1
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
loc_5e5f19:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 02Ch]
test eax, eax
mov dword ptr [esi + 04F4h], eax
je short loc_5e5f40
push offset aGunflash
push eax
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
add esp, 8
mov dword ptr [esi + 04F8h], eax
jmp short loc_5e5f4a
loc_5e5f40:
mov dword ptr [esi + 04F8h], 0
loc_5e5f4a:
mov ecx, edi
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov eax, dword ptr [esi + 0598h]
test eax, eax
mov dword ptr [esi + 0740h], ebp
je short loc_5e5f6a
cmp eax, 1
jne near ptr loc_5e6005
loc_5e5f6a:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ebx, [eax + esi*1 + 05A0h]
cmp dword ptr [ebx], 012h
jne near ptr loc_5e6005
cmp ebp, 0158h
jne short loc_5e6005
mov eax, dword ptr [ebx + 018h]
test eax, eax
jne short loc_5e6005
mov esi, dword ptr [esi + 018h]
push esi
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edi, eax
push 018h
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 010h
push 0
shl esi, 6
add eax, esi
push eax
lea ecx, [esp + 018h]
push ecx
push offset aMolotov_flame
mov ecx, offset g_fxMan
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [ebx + 018h], eax
je short loc_5e6005
push 1
mov ecx, eax
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [ebx + 018h]
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov ecx, dword ptr [ebx + 018h]
call near ptr _ZN10FxSystem_c4PlayEv
loc_5e6005:
pop edi
pop ebx
loc_5e6007:
pop esi
pop ebp
add esp, 0Ch
ret 4
db 090h
.text ends
end
