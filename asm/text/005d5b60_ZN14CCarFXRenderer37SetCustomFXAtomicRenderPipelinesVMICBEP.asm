.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic:near
public _ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
