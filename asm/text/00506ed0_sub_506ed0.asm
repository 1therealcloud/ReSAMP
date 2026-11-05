.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4dab60:near
public sub_506ed0
.text segment byte public use32 'CODE'
sub_506ed0:
add ecx, 04BCh
jmp near ptr sub_4dab60
db 090h,090h,090h,090h,090h
.text ends
end
