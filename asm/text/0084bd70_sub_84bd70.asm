.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85c5bc:byte
extern unk_b4e6c4:byte
public sub_84bd70
.text segment byte public use32 'CODE'
sub_84bd70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85c5bc]
fstp dword ptr ds:[unk_b4e6c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
