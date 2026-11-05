.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeaponInfo_dtor:near
extern __vector_destructor:near
extern aWeaponInfo:byte
public WeaponInfo_Dtor
.text segment byte public use32 'CODE'
WeaponInfo_Dtor:
push offset CWeaponInfo_dtor
push 050h
push 070h
push offset aWeaponInfo
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
