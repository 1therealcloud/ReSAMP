.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera22SetNewPlayerWeaponModeEsss
.text segment byte public use32 'CODE'
_ZN7CCamera22SetNewPlayerWeaponModeEsss:
mov ax, word ptr [esp + 4]
mov dx, word ptr [esp + 0Ch]
mov word ptr [ecx + 0830h], ax
mov ax, word ptr [esp + 8]
mov word ptr [ecx + 083Ah], dx
mov word ptr [ecx + 0838h], ax
mov dword ptr [ecx + 0834h], 0
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
