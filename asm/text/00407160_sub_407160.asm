.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
public _sub_407160
.text segment byte public use32 'CODE'
_sub_407160:
call near ptr _rand
and eax, 0FFFFh
ret
db 090h,090h,090h,090h,090h
.text ends
end
