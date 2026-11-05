.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866ed4:byte
extern unk_bb4a60:byte
public sub_84fba0
.text segment byte public use32 'CODE'
sub_84fba0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866ed4]
fstp dword ptr ds:[unk_bb4a60]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
