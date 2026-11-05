.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins16ms_cullCompsDistE:byte
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j:near
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern fZero:byte
extern gVehicleDistanceFromCamera:byte
extern unk_858b1c:byte
extern unk_858cc4:byte
extern unk_c88020:byte
public _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
public loc_73327e
public loc_733283
public loc_733315
public loc_73331e
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:
push ecx
fld dword ptr ds:[gVehicleDistanceFromCamera]
push ebx
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
push ebp
push esi
mov esi, dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_73331e
fld dword ptr ds:[gVehicleDistanceFromCamera]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_73327e
and byte ptr [eax + esi*1 + 3], 0DFh
jmp short loc_733283
loc_73327e:
or byte ptr [eax + esi*1 + 3], 020h
loc_733283:
fld dword ptr ds:[gVehicleDistanceFromCamera]
mov eax, dword ptr [esi + 03Ch]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins16ms_cullCompsDistE]
mov ebp, dword ptr [eax + 4]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
movzx ebx, word ptr [ecx + esi*1 + 2]
fnstsw ax
test ah, 041h
jne short loc_733315
test bh, 4
jne short loc_733315
fld dword ptr ds:[unk_c88020]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_733315
mov edx, dword ptr [esi + 4]
push edi
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push ebx
push ebp
mov edi, eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
push edi
call near ptr _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
pop edi
fnstsw ax
test ah, 041h
jne short loc_733315
test bl, bl
js short loc_73331e
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld dword ptr ds:[gVehicleDistanceFromCamera]
fmul dword ptr ds:[unk_858b1c]
fcompp
fnstsw ax
test ah, 5
jnp short loc_73331e
loc_733315:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_73331e:
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
