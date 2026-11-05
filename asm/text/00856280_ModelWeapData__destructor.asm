.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI16CWeaponModelInfoLi51EED2Ev:near
extern weaponModels:byte
public ModelWeapData__destructor
.text segment byte public use32 'CODE'
ModelWeapData__destructor:
mov ecx, offset weaponModels
jmp near ptr _ZN6CStoreI16CWeaponModelInfoLi51EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
