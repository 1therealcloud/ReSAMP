.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern unk_968f70:byte
public unknown_libname_149
.text segment byte public use32 'CODE'
unknown_libname_149:
mov ecx, offset unk_968f70
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
