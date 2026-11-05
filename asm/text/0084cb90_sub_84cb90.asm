.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85f394:byte
extern unk_b62c78:byte
public sub_84cb90
.text segment byte public use32 'CODE'
sub_84cb90:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85f394]
fstp dword ptr ds:[unk_b62c78]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
