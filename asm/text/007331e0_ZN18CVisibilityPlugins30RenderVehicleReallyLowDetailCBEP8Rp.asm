.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
extern _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:near
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern gVehicleDistanceFromCamera:byte
public _ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic
public loc_733223
public loc_733231
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
push esi
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
fnstsw ax
test ah, 1
jne short loc_733231
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
mov esi, dword ptr [esp + 8]
or byte ptr [eax + esi*1 + 3], 020h
mov eax, dword ptr [esi + 03Ch]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov eax, dword ptr [eax + ecx*1 + 4]
cmp eax, 0FFh
jne short loc_733223
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_733223:
push eax
push esi
call near ptr _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
add esp, 8
mov eax, esi
pop esi
ret
loc_733231:
mov eax, dword ptr [esp + 8]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
