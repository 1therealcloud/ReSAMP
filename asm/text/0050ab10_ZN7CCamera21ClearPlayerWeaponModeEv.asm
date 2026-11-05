.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera21ClearPlayerWeaponModeEv
.text segment byte public use32 'CODE'
_ZN7CCamera21ClearPlayerWeaponModeEv:
xor eax, eax
mov word ptr [ecx + 0830h], ax
mov word ptr [ecx + 083Ah], 1
mov word ptr [ecx + 0838h], 0FFFFh
mov dword ptr [ecx + 0834h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
