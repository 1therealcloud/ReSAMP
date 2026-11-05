.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelD2Ev:near
extern unk_968f40:byte
public unknown_libname_148
.text segment byte public use32 'CODE'
unknown_libname_148:
mov ecx, offset unk_968f40
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
