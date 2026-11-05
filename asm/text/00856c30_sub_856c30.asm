.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeapon16ms_PelletTestColE:byte
extern _ZN9CColModelD2Ev:near
public sub_856c30
.text segment byte public use32 'CODE'
sub_856c30:
mov ecx, offset _ZN7CWeapon16ms_PelletTestColE
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
