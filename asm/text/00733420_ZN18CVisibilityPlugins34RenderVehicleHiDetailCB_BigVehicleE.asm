.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins19ms_cullBigCompsDistE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j:near
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern fZero:byte
extern gVehicleDistanceFromCamera:byte
extern unk_858cc4:byte
extern unk_c88020:byte
public _ZN18CVisibilityPlugins34RenderVehicleHiDetailCB_BigVehicleEP8RpAtomic
public loc_73345c
public loc_733461
public loc_7334d5
public loc_7334de
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins34RenderVehicleHiDetailCB_BigVehicleEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
push ebx
fcomp dword ptr ds:[_ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE]
push esi
mov esi, dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_7334de
fld dword ptr ds:[gVehicleDistanceFromCamera]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_73345c
and byte ptr [eax + esi*1 + 3], 0DFh
jmp short loc_733461
loc_73345c:
or byte ptr [eax + esi*1 + 3], 020h
loc_733461:
fld dword ptr ds:[gVehicleDistanceFromCamera]
mov eax, dword ptr [esi + 03Ch]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins19ms_cullBigCompsDistE]
mov ebx, dword ptr [eax + 4]
fnstsw ax
test ah, 041h
jne short loc_7334d5
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
test byte ptr [ecx + esi*1 + 3], 4
jne short loc_7334d5
fld dword ptr ds:[unk_c88020]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_7334d5
mov edx, dword ptr [esi + 4]
push edi
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov edi, eax
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
movzx ecx, word ptr [eax + esi*1 + 2]
add esp, 4
push ecx
push ebx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
push edi
call near ptr _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j
fcomp dword ptr ds:[fZero]
add esp, 0Ch
pop edi
fnstsw ax
test ah, 041h
je short loc_7334de
loc_7334d5:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_7334de:
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
