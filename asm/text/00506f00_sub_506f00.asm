.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4dae40:near
public sub_506f00
.text segment byte public use32 'CODE'
sub_506f00:
add ecx, 04BCh
jmp near ptr sub_4dae40
db 090h,090h,090h,090h,090h
.text ends
end
