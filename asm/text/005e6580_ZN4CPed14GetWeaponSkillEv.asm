.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
public _ZN4CPed14GetWeaponSkillEv
.text segment byte public use32 'CODE'
_ZN4CPed14GetWeaponSkillEv:
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + ecx*1 + 05A0h]
push eax
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
