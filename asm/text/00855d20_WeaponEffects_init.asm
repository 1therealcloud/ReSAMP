.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CWeaponEffectsC2Ev:near
extern _ZN14CWeaponEffectsD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern gCrossHair:byte
extern sub_856c40:near
public WeaponEffects_init
.text segment byte public use32 'CODE'
WeaponEffects_init:
push offset _ZN14CWeaponEffectsD2Ev
push offset _ZN14CWeaponEffectsC2Ev
push 2
push 02Ch
push offset gCrossHair
call near ptr __vector_constructor
push offset sub_856c40
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
