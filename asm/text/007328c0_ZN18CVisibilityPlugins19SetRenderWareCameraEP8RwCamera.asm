.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins10ms_pCameraE:byte
extern _ZN18CVisibilityPlugins13ms_pedLodDistE:byte
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern _ZN18CVisibilityPlugins14ms_pedFadeDistE:byte
extern _ZN18CVisibilityPlugins16ms_cullCompsDistE:byte
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins18ms_vehicleLod1DistE:byte
extern _ZN18CVisibilityPlugins19ms_cullBigCompsDistE:byte
extern _ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern fTrainPlaneLODDistance:byte
extern fVehicleLODDistance:byte
extern g_blendDist_:byte
extern unk_858b34:byte
extern unk_858b40:byte
extern unk_858cb4:byte
extern unk_b6f118:byte
extern unk_b6f11c:byte
public _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:
fld dword ptr ds:[unk_b6f118]
mov eax, dword ptr [esp + 4]
fmul dword ptr ds:[g_blendDist_]
mov dword ptr ds:[_ZN18CVisibilityPlugins10ms_pCameraE], eax
mov eax, dword ptr [eax + 4]
add eax, 040h
fld st(0)
mov dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE], eax
fmul st(0), st(1)
fstp dword ptr ds:[_ZN18CVisibilityPlugins16ms_cullCompsDistE]
fstp st(0)
fld dword ptr ds:[unk_b6f118]
fmul dword ptr ds:[unk_858b40]
fld st(0)
fmul st(0), st(1)
fstp dword ptr ds:[_ZN18CVisibilityPlugins19ms_cullBigCompsDistE]
fstp st(0)
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_858cb4]
fld st(0)
fmul st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
fstp st(0)
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[fVehicleLODDistance]
fld st(0)
fmul st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
fstp st(0)
fld dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[fTrainPlaneLODDistance]
fld st(0)
fmulp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fst dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod1DistE]
fstp dword ptr ds:[_ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE]
fld dword ptr ds:[unk_b6f118]
fmul dword ptr ds:[unk_858b34]
fld st(0)
fmul st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[_ZN18CVisibilityPlugins13ms_pedLodDistE]
fstp st(0)
fld dword ptr ds:[unk_b6f118]
fmul dword ptr ds:[fVehicleLODDistance]
fld st(0)
fmul st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[_ZN18CVisibilityPlugins14ms_pedFadeDistE]
fstp st(0)
ret
db 090h,090h,090h,090h,090h
.text ends
end
