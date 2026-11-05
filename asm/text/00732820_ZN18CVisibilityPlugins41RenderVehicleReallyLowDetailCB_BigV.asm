.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE:byte
extern gVehicleDistanceFromCamera:byte
public _ZN18CVisibilityPlugins41RenderVehicleReallyLowDetailCB_BigVehicleEP8RpAtomic
public loc_732845
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins41RenderVehicleReallyLowDetailCB_BigVehicleEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE]
fnstsw ax
test ah, 1
jne short loc_732845
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_732845:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
