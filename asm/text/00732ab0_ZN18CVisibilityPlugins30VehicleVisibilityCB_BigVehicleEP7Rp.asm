.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump:near
public _ZN18CVisibilityPlugins30VehicleVisibilityCB_BigVehicleEP7RpClump
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins30VehicleVisibilityCB_BigVehicleEP7RpClump:
jmp near ptr _ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
