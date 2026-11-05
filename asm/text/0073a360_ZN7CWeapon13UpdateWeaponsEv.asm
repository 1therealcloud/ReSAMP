.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion6UpdateEv:near
extern _ZN11CBulletInfo6UpdateEv:near
extern _ZN15CProjectileInfo6UpdateEv:near
extern _ZN9CShotInfo6UpdateEv:near
public _ZN7CWeapon13UpdateWeaponsEv
.text segment byte public use32 'CODE'
_ZN7CWeapon13UpdateWeaponsEv:
call near ptr _ZN9CShotInfo6UpdateEv
call near ptr _ZN10CExplosion6UpdateEv
call near ptr _ZN15CProjectileInfo6UpdateEv
jmp near ptr _ZN11CBulletInfo6UpdateEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
