.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTempColModels17ms_colModelWeaponE:byte
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern sub_856100:near
public sub_849600
.text segment byte public use32 'CODE'
sub_849600:
mov ecx, offset _ZN14CTempColModels17ms_colModelWeaponE
call near ptr _ZN9CColModelC2Ev
push offset sub_856100
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
