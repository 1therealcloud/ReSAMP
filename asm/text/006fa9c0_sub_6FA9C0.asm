.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4d6:byte
public _sub_6FA9C0
.text segment byte public use32 'CODE'
_sub_6FA9C0:
mov ax, word ptr ds:[unk_b7c4d6]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
