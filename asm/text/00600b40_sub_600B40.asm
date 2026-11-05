.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5fff90:near
public _sub_600B40
.text segment byte public use32 'CODE'
_sub_600B40:
add ecx, 01Ch
jmp near ptr sub_5fff90
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
