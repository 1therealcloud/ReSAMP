.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins12RenderAtomicEPvf:near
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
extern gVehicleDistanceFromCamera:byte
public _ZN18CVisibilityPlugins33RenderVehicleHiDetailAlphaCB_BoatEP8RpAtomic
public loc_7344da
public loc_7344df
public loc_734514
public loc_73451d
public loc_734524
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins33RenderVehicleHiDetailAlphaCB_BoatEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
sub esp, 0Ch
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
fnstsw ax
test ah, 5
jp short loc_734524
fld dword ptr ds:[gVehicleDistanceFromCamera]
push esi
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
mov esi, dword ptr [esp + 014h]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_7344da
and byte ptr [eax + esi*1 + 3], 0DFh
jmp short loc_7344df
loc_7344da:
or byte ptr [eax + esi*1 + 3], 020h
loc_7344df:
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
test byte ptr [eax + esi*1 + 2], 040h
je short loc_734514
mov ecx, dword ptr ds:[gVehicleDistanceFromCamera]
lea edx, [esp + 4]
mov dword ptr [esp + 0Ch], ecx
push edx
mov ecx, offset _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE
mov dword ptr [esp + 8], esi
mov dword ptr [esp + 0Ch], offset _ZN18CVisibilityPlugins12RenderAtomicEPvf
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
jne short loc_73451d
loc_734514:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_73451d:
mov eax, esi
pop esi
add esp, 0Ch
ret
loc_734524:
mov eax, dword ptr [esp + 010h]
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
