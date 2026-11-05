.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866d7c:byte
extern unk_bb3dd4:byte
public sub_84f7a0
.text segment byte public use32 'CODE'
sub_84f7a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866d7c]
fstp dword ptr ds:[unk_bb3dd4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
