.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4c8:byte
public _sub_53D4C0
.text segment byte public use32 'CODE'
_sub_53D4C0:
mov ax, word ptr ds:[unk_b7c4c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
