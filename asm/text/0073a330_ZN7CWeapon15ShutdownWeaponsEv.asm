.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion8ShutdownEv:near
extern _ZN11CBulletInfo8ShutdownEv:near
extern _ZN11CWeaponInfo8ShutdownEv:near
extern _ZN15CProjectileInfo8ShutdownEv:near
extern _ZN7CWeapon16ms_PelletTestColE:byte
extern _ZN9CColModel22RemoveCollisionVolumesEv:near
extern _ZN9CShotInfo8ShutdownEv:near
public _ZN7CWeapon15ShutdownWeaponsEv
.text segment byte public use32 'CODE'
_ZN7CWeapon15ShutdownWeaponsEv:
call near ptr _ZN11CWeaponInfo8ShutdownEv
call near ptr _ZN9CShotInfo8ShutdownEv
call near ptr _ZN10CExplosion8ShutdownEv
call near ptr _ZN15CProjectileInfo8ShutdownEv
call near ptr _ZN11CBulletInfo8ShutdownEv
mov ecx, offset _ZN7CWeapon16ms_PelletTestColE
jmp near ptr _ZN9CColModel22RemoveCollisionVolumesEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
