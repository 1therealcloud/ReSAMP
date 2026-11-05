.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_681820:near
public _sub_608310
.text segment byte public use32 'CODE'
_sub_608310:
add ecx, 4
jmp near ptr sub_681820
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
