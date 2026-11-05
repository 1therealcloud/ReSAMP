.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump:near
public _ZN4CPed18RemoveGogglesModelEv
public loc_5df1cb
public loc_5df1fb
.text segment byte public use32 'CODE'
_ZN4CPed18RemoveGogglesModelEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 04FCh]
test eax, eax
je short loc_5df1fb
push eax
call near ptr _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump
add esp, 4
mov ecx, eax
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, dword ptr [esi + 04FCh]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_5df1cb
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_5df1cb
mov ecx, dword ptr [esi + 04FCh]
push 0
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_5df1cb:
mov edx, dword ptr [esi + 04FCh]
push edx
call near ptr _Z14RpClumpDestroyP7RpClump
mov eax, dword ptr [esi + 0500h]
add esp, 4
test eax, eax
mov dword ptr [esi + 04FCh], 0
je short loc_5df1fb
mov byte ptr [eax], 0
mov dword ptr [esi + 0500h], 0
loc_5df1fb:
pop esi
ret
db 090h,090h,090h
.text ends
end
