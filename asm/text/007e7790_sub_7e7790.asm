.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_1_3:byte
public sub_7e7790
.text segment byte public use32 'CODE'
sub_7e7790:
mov eax, offset a1_1_3
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
