.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6ec2d:byte
public _sub_50AB40
.text segment byte public use32 'CODE'
_sub_50AB40:
mov byte ptr ds:[unk_b6ec2d], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
