.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z29forceLinearFilteringAtomicsCBP8RpAtomicPv:near
public _Z29SetFilterModeOnClumpsTexturesP7RpClump19RwTextureFilterMode
.text segment byte public use32 'CODE'
_Z29SetFilterModeOnClumpsTexturesP7RpClump19RwTextureFilterMode:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push offset _Z29forceLinearFilteringAtomicsCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
