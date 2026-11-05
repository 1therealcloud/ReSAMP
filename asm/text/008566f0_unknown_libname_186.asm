.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAnimBlendAssocGroupD2Ev:near
extern unk_bc4020:byte
public unknown_libname_186
.text segment byte public use32 'CODE'
unknown_libname_186:
mov ecx, offset unk_bc4020
jmp near ptr _ZN20CAnimBlendAssocGroupD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
