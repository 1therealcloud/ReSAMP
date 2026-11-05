.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeapon16ms_PelletTestColE:byte
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern sub_856c30:near
public sub_855c40
.text segment byte public use32 'CODE'
sub_855c40:
mov ecx, offset _ZN7CWeapon16ms_PelletTestColE
call near ptr _ZN9CColModelC2Ev
push offset sub_856c30
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
