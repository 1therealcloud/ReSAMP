.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeaponD2Ev:near
extern __vector_destructor:near
public sub_5d28b0
.text segment byte public use32 'CODE'
sub_5d28b0:
push offset _ZN7CWeaponD2Ev
push 0Dh
push 01Ch
add ecx, 014h
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
