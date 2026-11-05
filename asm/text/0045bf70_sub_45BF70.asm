.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_45b730:near
public _sub_45BF70
.text segment byte public use32 'CODE'
_sub_45BF70:
mov byte ptr [ecx], 1
jmp near ptr sub_45b730
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
