.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13GetPipelineIDP8RpAtomic:near
extern _ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry:near
public _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
public loc_5d7f73
public loc_5d7f77
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z13GetPipelineIDP8RpAtomic
mov esi, dword ptr [esi + 018h]
add esp, 4
cmp eax, 053F2009Ch
je short loc_5d7f77
cmp eax, 053F20098h
je short loc_5d7f77
push esi
call near ptr _ZN25CCustomBuildingDNPipeline21GetExtraVertColourPtrEP10RpGeometry
add esp, 4
test eax, eax
je short loc_5d7f73
mov eax, dword ptr [esi + 030h]
test eax, eax
jne short loc_5d7f77
loc_5d7f73:
xor eax, eax
pop esi
ret
loc_5d7f77:
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
