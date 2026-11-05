.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeaponInfo_ctor:near
extern CWeaponInfo_dtor:near
extern WeaponInfo_Dtor:near
extern __vector_constructor:near
extern _atexit:near
extern aWeaponInfo:byte
public WeaponInfo_Init
.text segment byte public use32 'CODE'
WeaponInfo_Init:
push offset CWeaponInfo_dtor
push offset CWeaponInfo_ctor
push 050h
push 070h
push offset aWeaponInfo
call near ptr __vector_constructor
push offset WeaponInfo_Dtor
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
