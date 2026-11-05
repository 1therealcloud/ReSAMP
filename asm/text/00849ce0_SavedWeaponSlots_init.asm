.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic16SavedWeaponSlotsE:byte
extern _ZN7CWeaponC2Ev:near
extern _ZN7CWeaponD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856110:near
public SavedWeaponSlots_init
.text segment byte public use32 'CODE'
SavedWeaponSlots_init:
push offset _ZN7CWeaponD2Ev
push offset _ZN7CWeaponC2Ev
push 0Dh
push 01Ch
push offset _ZN10CGameLogic16SavedWeaponSlotsE
call near ptr __vector_constructor
push offset sub_856110
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
