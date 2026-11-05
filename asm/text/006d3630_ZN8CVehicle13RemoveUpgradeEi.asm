.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RemoveUpgradeCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
public _ZN8CVehicle13RemoveUpgradeEi
.text segment byte public use32 'CODE'
_ZN8CVehicle13RemoveUpgradeEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 018h]
push eax
push offset _Z15RemoveUpgradeCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
