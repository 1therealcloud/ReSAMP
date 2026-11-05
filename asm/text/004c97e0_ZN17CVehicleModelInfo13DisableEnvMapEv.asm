.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv:near
public _ZN17CVehicleModelInfo13DisableEnvMapEv
public loc_4c97fa
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo13DisableEnvMapEv:
mov eax, dword ptr [ecx + 01Ch]
test eax, eax
je short loc_4c97fa
push 0FFFFh
push offset _ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_4c97fa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
