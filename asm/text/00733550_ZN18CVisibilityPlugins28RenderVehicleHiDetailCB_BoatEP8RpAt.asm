.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern gVehicleDistanceFromCamera:byte
public _ZN18CVisibilityPlugins28RenderVehicleHiDetailCB_BoatEP8RpAtomic
public loc_733592
public loc_7335a4
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins28RenderVehicleHiDetailCB_BoatEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
fnstsw ax
test ah, 5
jp short loc_7335a4
fld dword ptr ds:[gVehicleDistanceFromCamera]
push esi
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
mov esi, dword ptr [esp + 8]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_733592
and byte ptr [eax + esi*1 + 3], 0DFh
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_733592:
or byte ptr [eax + esi*1 + 3], 020h
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_7335a4:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
