.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic:near
public _ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic:
jmp near ptr _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
