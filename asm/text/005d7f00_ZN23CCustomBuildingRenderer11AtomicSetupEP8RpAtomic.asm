.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingPipeline21CustomPipeAtomicSetupEP8RpAtomic:near
extern _ZN25CCustomBuildingDNPipeline21CustomPipeAtomicSetupEP8RpAtomic:near
extern _ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry:near
public _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic
public loc_5d7f29
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 018h]
push esi
call near ptr _ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry
add esp, 4
test eax, eax
je short loc_5d7f29
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_5d7f29
push edi
call near ptr _ZN25CCustomBuildingDNPipeline21CustomPipeAtomicSetupEP8RpAtomic
add esp, 4
pop edi
pop esi
ret
loc_5d7f29:
push edi
call near ptr _ZN23CCustomBuildingPipeline21CustomPipeAtomicSetupEP8RpAtomic
add esp, 4
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
