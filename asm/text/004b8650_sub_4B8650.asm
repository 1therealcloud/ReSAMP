.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ab700:near
public _sub_4B8650
.text segment byte public use32 'CODE'
_sub_4B8650:
add ecx, 068h
jmp near ptr sub_4ab700
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
