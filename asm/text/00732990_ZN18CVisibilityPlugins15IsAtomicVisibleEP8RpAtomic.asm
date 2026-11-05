.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern _ZN18CVisibilityPlugins10ms_pCameraE:byte
public _ZN18CVisibilityPlugins15IsAtomicVisibleEP8RpAtomic
public loc_7329a7
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins15IsAtomicVisibleEP8RpAtomic:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
test byte ptr [esi + 04Ch], 2
je short loc_7329a7
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_7329a7:
lea eax, [esi + 01Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [eax + 0Ch]
mov eax, dword ptr [esi + 4]
add eax, 010h
push eax
mov dword ptr [esp + 010h], ecx
push 1
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 018h], edx
push ecx
lea edx, [esp + 010h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins10ms_pCameraE]
lea eax, [esp + 014h]
push eax
push ecx
call near ptr _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
add esp, 018h
neg eax
sbb eax, eax
neg eax
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
