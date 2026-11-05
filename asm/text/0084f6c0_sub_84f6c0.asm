.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866d70:byte
extern unk_baf660:byte
public sub_84f6c0
.text segment byte public use32 'CODE'
sub_84f6c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866d70]
fstp dword ptr ds:[unk_baf660]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
