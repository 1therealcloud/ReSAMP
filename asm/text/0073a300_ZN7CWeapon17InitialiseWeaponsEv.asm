.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion10InitialiseEv:near
extern _ZN11CBulletInfo10InitialiseEv:near
extern _ZN11CWeaponInfo10InitialiseEv:near
extern _ZN15CProjectileInfo10InitialiseEv:near
extern _ZN7CWeapon13ms_bTakePhotoE:byte
extern _ZN7CWeapon26ms_bPhotographHasBeenTakenE:byte
extern _ZN9CShotInfo10InitialiseEv:near
public _ZN7CWeapon17InitialiseWeaponsEv
.text segment byte public use32 'CODE'
_ZN7CWeapon17InitialiseWeaponsEv:
call near ptr _ZN11CWeaponInfo10InitialiseEv
call near ptr _ZN9CShotInfo10InitialiseEv
call near ptr _ZN10CExplosion10InitialiseEv
call near ptr _ZN15CProjectileInfo10InitialiseEv
call near ptr _ZN11CBulletInfo10InitialiseEv
xor al, al
mov byte ptr ds:[_ZN7CWeapon26ms_bPhotographHasBeenTakenE], al
mov byte ptr ds:[_ZN7CWeapon13ms_bTakePhotoE], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
