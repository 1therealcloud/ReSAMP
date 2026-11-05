.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2918:byte
public sub_80e990
.text segment byte public use32 'CODE'
sub_80e990:
mov eax, offset unk_8e2918
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
