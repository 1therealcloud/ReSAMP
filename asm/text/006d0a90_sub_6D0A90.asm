.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4d0:byte
public _sub_6D0A90
.text segment byte public use32 'CODE'
_sub_6D0A90:
mov ax, word ptr ds:[unk_b7c4d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
