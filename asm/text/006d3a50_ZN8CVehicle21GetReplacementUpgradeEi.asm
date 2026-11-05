.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24FindReplacementUpgradeCBP8RwObjectPv:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic:near
public _ZN8CVehicle21GetReplacementUpgradeEi
public loc_6d3a99
.text segment byte public use32 'CODE'
_ZN8CVehicle21GetReplacementUpgradeEi:
sub esp, 8
mov eax, dword ptr [ecx + 018h]
push esi
mov esi, dword ptr [esp + 010h]
push esi
push eax
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
lea ecx, [esp + 0Ch]
push ecx
push offset _Z24FindReplacementUpgradeCBP8RwObjectPv
push eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], 0
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 01Ch]
add esp, 014h
test eax, eax
pop esi
je short loc_6d3a99
push eax
call near ptr _ZN18CVisibilityPlugins17GetModelInfoIndexEP8RpAtomic
add esp, 4
add esp, 8
ret 4
loc_6d3a99:
or eax, 0FFFFFFFFh
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
