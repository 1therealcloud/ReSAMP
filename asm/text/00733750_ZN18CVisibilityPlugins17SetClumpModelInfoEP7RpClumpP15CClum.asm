.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins19VehicleVisibilityCBEP7RpClump:near
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
extern _ZN18CVisibilityPlugins20ms_framePluginOffsetE:byte
extern _ZN18CVisibilityPlugins30VehicleVisibilityCB_BigVehicleEP7RpClump:near
public _ZN18CVisibilityPlugins17SetClumpModelInfoEP7RpClumpP15CClumpModelInfo
public loc_73378d
public loc_73379a
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17SetClumpModelInfoEP7RpClumpP15CClumpModelInfo:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_framePluginOffsetE]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + eax*1], esi
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp al, 6
jne short loc_73379a
mov esi, dword ptr [esi + 03Ch]
cmp esi, 6
je short loc_73378d
cmp esi, 8
je short loc_73378d
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov dword ptr [eax + edi*1], offset _ZN18CVisibilityPlugins19VehicleVisibilityCBEP7RpClump
pop edi
pop esi
ret
loc_73378d:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov dword ptr [ecx + edi*1], offset _ZN18CVisibilityPlugins30VehicleVisibilityCB_BigVehicleEP7RpClump
loc_73379a:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
