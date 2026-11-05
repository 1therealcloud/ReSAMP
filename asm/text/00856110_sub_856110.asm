.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic16SavedWeaponSlotsE:byte
extern _ZN7CWeaponD2Ev:near
extern __vector_destructor:near
public sub_856110
.text segment byte public use32 'CODE'
sub_856110:
push offset _ZN7CWeaponD2Ev
push 0Dh
push 01Ch
push offset _ZN10CGameLogic16SavedWeaponSlotsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
