.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstObjectP7RwFrame:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:near
extern _ZN15CClumpModelInfo19SetAtomicRendererCBEP8RpAtomicPv:near
extern _ZN15CClumpModelInfo8SetClumpEP7RpClump:near
extern _ZN18CVisibilityPlugins14RenderWeaponCBEP8RpAtomic:near
extern _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:near
extern aGunflash:byte
public _ZN16CWeaponModelInfo8SetClumpEP7RpClump
public loc_4c996a
.text segment byte public use32 'CODE'
_ZN16CWeaponModelInfo8SetClumpEP7RpClump:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN15CClumpModelInfo8SetClumpEP7RpClump
push offset _ZN18CVisibilityPlugins14RenderWeaponCBEP8RpAtomic
push offset _ZN15CClumpModelInfo19SetAtomicRendererCBEP8RpAtomicPv
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push offset aGunflash
push esi
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
add esp, 014h
test eax, eax
je short loc_4c996a
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov esi, eax
add esp, 4
test esi, esi
je short loc_4c996a
push 0
push esi
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
mov eax, dword ptr [esi + 018h]
mov byte ptr [esi + 2], 0
mov ecx, dword ptr [eax + 020h]
mov edx, dword ptr [ecx]
add esp, 8
mov dword ptr [edx + 0Ch], 041800000h
loc_4c996a:
pop esi
ret 4
db 090h,090h
.text ends
end
