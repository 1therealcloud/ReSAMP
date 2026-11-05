.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25GetAnimHierarchyFromClumpP7RpClump:near
extern _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump:near
extern _ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation:near
extern _ZN15CClumpModelInfo19SetAtomicRendererCBEP8RpAtomicPv:near
extern _ZN15CClumpModelInfo8SetClumpEP7RpClump:near
extern _ZN18CVisibilityPlugins11RenderPedCBEP8RpAtomic:near
extern pedComponents:byte
public _ZN13CPedModelInfo8SetClumpEP7RpClump
public loc_4c7369
.text segment byte public use32 'CODE'
_ZN13CPedModelInfo8SetClumpEP7RpClump:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _ZN15CClumpModelInfo8SetClumpEP7RpClump
push offset pedComponents
mov ecx, esi
call near ptr _ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation
mov eax, dword ptr [esi + 034h]
test eax, eax
jne short loc_4c7369
push edi
mov ecx, esi
call near ptr _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump
loc_4c7369:
mov eax, dword ptr [esi + 01Ch]
push offset _ZN18CVisibilityPlugins11RenderPedCBEP8RpAtomic
push offset _ZN15CClumpModelInfo19SetAtomicRendererCBEP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push edi
call near ptr _Z25GetAnimHierarchyFromClumpP7RpClump
add esp, 010h
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
