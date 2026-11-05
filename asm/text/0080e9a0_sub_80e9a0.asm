.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2978:byte
public sub_80e9a0
.text segment byte public use32 'CODE'
sub_80e9a0:
mov eax, offset unk_8e2978
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
