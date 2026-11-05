.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
public _ZN10CPlayerPed17ResetSprintEnergyEv
.text segment byte public use32 'CODE'
_ZN10CPlayerPed17ResetSprintEnergyEv:
push esi
mov esi, dword ptr [ecx + 0480h]
push 7
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fstp dword ptr [esi + 018h]
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
