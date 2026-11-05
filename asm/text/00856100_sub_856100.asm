.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTempColModels17ms_colModelWeaponE:byte
extern _ZN9CColModelD2Ev:near
public sub_856100
.text segment byte public use32 'CODE'
sub_856100:
mov ecx, offset _ZN14CTempColModels17ms_colModelWeaponE
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
