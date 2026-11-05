.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere:near
extern _ZN18CVisibilityPlugins10ms_pCameraE:byte
extern _ZN18CVisibilityPlugins20ms_framePluginOffsetE:byte
public _ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump:
sub esp, 010h
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_framePluginOffsetE]
mov eax, dword ptr [edx + ecx*1]
mov edx, dword ptr [eax + 014h]
mov edx, dword ptr [edx + 024h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 014h]
mov edx, dword ptr [edx + 018h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 014h]
mov edx, dword ptr [edx + 01Ch]
mov dword ptr [esp + 4], edx
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 020h]
push ecx
mov dword ptr [esp + 0Ch], edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
push 1
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 010h]
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins10ms_pCameraE]
lea edx, [esp + 014h]
push edx
push eax
call near ptr _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
neg eax
sbb eax, eax
neg eax
add esp, 02Ch
ret
db 090h,090h,090h
.text ends
end
