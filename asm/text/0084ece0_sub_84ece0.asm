.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_865054:byte
extern unk_ba18e4:byte
public sub_84ece0
.text segment byte public use32 'CODE'
sub_84ece0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_865054]
fstp dword ptr ds:[unk_ba18e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
