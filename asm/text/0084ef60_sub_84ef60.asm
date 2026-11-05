.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8665b4:byte
extern unk_ba82ec:byte
public sub_84ef60
.text segment byte public use32 'CODE'
sub_84ef60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8665b4]
fstp dword ptr ds:[unk_ba82ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
