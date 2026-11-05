.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85f064:byte
extern unk_b5f8a4:byte
public sub_84c1f0
.text segment byte public use32 'CODE'
sub_84c1f0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85f064]
fstp dword ptr ds:[unk_b5f8a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
