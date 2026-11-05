.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic:near
extern _ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic:near
extern _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic:near
extern _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:near
public _atomicSetupLightingCB
public loc_4c4f4f
public loc_4c4f64
.text segment byte public use32 'CODE'
_atomicSetupLightingCB:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
push esi
je short loc_4c4f4f
call near ptr _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_4c4f4f:
call near ptr _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
je short loc_4c4f64
push esi
call near ptr _ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic
add esp, 4
loc_4c4f64:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
