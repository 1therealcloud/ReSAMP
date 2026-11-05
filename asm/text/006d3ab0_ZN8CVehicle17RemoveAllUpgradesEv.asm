.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19RemoveAllUpgradesCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
public _ZN8CVehicle17RemoveAllUpgradesEv
.text segment byte public use32 'CODE'
_ZN8CVehicle17RemoveAllUpgradesEv:
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push 0
push offset _Z19RemoveAllUpgradesCBP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
lea edi, [esi + 043Ah]
mov ecx, 7
or eax, 0FFFFFFFFh
rep stosd
add esp, 0Ch
stosw
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
