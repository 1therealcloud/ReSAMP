.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCollisionDataC2Ev:near
extern unk_c1cd68:byte
public unknown_libname_132
.text segment byte public use32 'CODE'
unknown_libname_132:
mov ecx, offset unk_c1cd68
jmp near ptr _ZN14CCollisionDataC2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
