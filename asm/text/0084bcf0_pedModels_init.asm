.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedsModels__constructor:near
extern _atexit:near
extern pedModels:byte
extern sub_8562b0:near
public pedModels_init
.text segment byte public use32 'CODE'
pedModels_init:
mov ecx, offset pedModels
call near ptr CPedsModels__constructor
push offset sub_8562b0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
