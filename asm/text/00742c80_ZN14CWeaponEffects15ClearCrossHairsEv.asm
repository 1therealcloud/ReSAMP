.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gCrossHair:byte
extern unk_c8a890:byte
public _ZN14CWeaponEffects15ClearCrossHairsEv
public loc_742c85
.text segment byte public use32 'CODE'
_ZN14CWeaponEffects15ClearCrossHairsEv:
mov eax, offset gCrossHair
loc_742c85:
mov byte ptr [eax], 0
add eax, 02Ch
cmp eax, offset unk_c8a890
jl short loc_742c85
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
