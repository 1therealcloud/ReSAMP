.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4dbdf0:near
public sub_506ec0
.text segment byte public use32 'CODE'
sub_506ec0:
add ecx, 04BCh
jmp near ptr sub_4dbdf0
db 090h,090h,090h,090h,090h
.text ends
end
