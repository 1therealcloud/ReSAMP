.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern _ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump:near
extern _ZN18CVisibilityPlugins18ms_vehicleLod1DistE:byte
public _ZN18CVisibilityPlugins19VehicleVisibilityCBEP7RpClump
public loc_733742
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins19VehicleVisibilityCBEP7RpClump:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
add eax, 030h
fld dword ptr [eax + 4]
add esp, 4
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod1DistE]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_733742
xor eax, eax
pop esi
ret
loc_733742:
push esi
call near ptr _ZN18CVisibilityPlugins15FrustumSphereCBEP7RpClump
add esp, 4
pop esi
ret
db 090h,090h,090h
.text ends
end
