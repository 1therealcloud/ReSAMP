.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN7CCameraD2Ev:near
public camera_deinit
.text segment byte public use32 'CODE'
camera_deinit:
mov ecx, offset TheCamera
jmp near ptr _ZN7CCameraD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
