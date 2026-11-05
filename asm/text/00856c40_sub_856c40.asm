.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CWeaponEffectsD2Ev:near
extern __vector_destructor:near
extern gCrossHair:byte
public sub_856c40
.text segment byte public use32 'CODE'
sub_856c40:
push offset _ZN14CWeaponEffectsD2Ev
push 2
push 02Ch
push offset gCrossHair
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
