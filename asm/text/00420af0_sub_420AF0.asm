.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
public _sub_420AF0
.text segment byte public use32 'CODE'
_sub_420AF0:
call near ptr _rand
cmp eax, 03FFFh
setl al
ret
db 090h,090h
.text ends
end
