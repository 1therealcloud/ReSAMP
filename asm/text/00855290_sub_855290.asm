.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8729b4:byte
extern unk_c7c734:byte
public sub_855290
.text segment byte public use32 'CODE'
sub_855290:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8729b4]
fstp dword ptr ds:[unk_c7c734]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
