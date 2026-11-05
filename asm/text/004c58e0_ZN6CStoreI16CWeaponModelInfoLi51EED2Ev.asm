.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CWeaponModelInfoD2Ev:near
extern __vector_destructor:near
public _ZN6CStoreI16CWeaponModelInfoLi51EED2Ev
.text segment byte public use32 'CODE'
_ZN6CStoreI16CWeaponModelInfoLi51EED2Ev:
push offset _ZN16CWeaponModelInfoD2Ev
push 033h
push 028h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
