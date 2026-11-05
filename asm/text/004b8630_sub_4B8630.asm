.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ab6d0:near
public _sub_4B8630
.text segment byte public use32 'CODE'
_sub_4B8630:
add ecx, 068h
jmp near ptr sub_4ab6d0
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
