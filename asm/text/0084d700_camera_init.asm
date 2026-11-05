.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN7CCameraC2Ev:near
extern _atexit:near
extern camera_deinit:near
public camera_init
.text segment byte public use32 'CODE'
camera_init:
mov ecx, offset TheCamera
call near ptr _ZN7CCameraC2Ev
push offset camera_deinit
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
