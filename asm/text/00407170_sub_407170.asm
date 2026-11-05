.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
public _sub_407170
.text segment byte public use32 'CODE'
_sub_407170:
jmp near ptr _rand
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
