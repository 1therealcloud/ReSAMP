.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866e6c:byte
extern unk_bb4a48:byte
public sub_84fae0
.text segment byte public use32 'CODE'
sub_84fae0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866e6c]
fstp dword ptr ds:[unk_bb4a48]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
