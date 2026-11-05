.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN26CAEGlobalWeaponAudioEntity13AddAudioEventEi11eWeaponTypeP9CPhysical:near
public _ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17ReportWeaponEventEi11eWeaponTypeP9CPhysical:
mov ecx, dword ptr [ecx + 01E34h]
jmp near ptr _ZN26CAEGlobalWeaponAudioEntity13AddAudioEventEi11eWeaponTypeP9CPhysical
db 090h,090h,090h,090h,090h
.text ends
end
