.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_0_12:byte
public sub_7d3460
.text segment byte public use32 'CODE'
sub_7d3460:
mov eax, offset a1_0_12
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
