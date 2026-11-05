.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic:near
extern _ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv:near
extern _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic:near
extern _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:near
public _ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic
public loc_4c48f2
public loc_4c4909
.text segment byte public use32 'CODE'
_ZN22CDamageAtomicModelInfo16SetDamagedAtomicEP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
push esi
mov dword ptr [ecx + 020h], esi
call near ptr _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
push esi
je short loc_4c48f2
call near ptr _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic
add esp, 4
pop esi
ret 4
loc_4c48f2:
call near ptr _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
je short loc_4c4909
push 0
push esi
call near ptr _ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv
add esp, 8
loc_4c4909:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
