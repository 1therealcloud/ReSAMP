.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic:near
public dummy_5D5B30
.text segment byte public use32 'CODE'
dummy_5D5B30:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN24CCustomCarEnvMapPipeline21CustomPipeAtomicSetupEP8RpAtomic
add esp, 4
ret
db 090h,090h
.text ends
end
