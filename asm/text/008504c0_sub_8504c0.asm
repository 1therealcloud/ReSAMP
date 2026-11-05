.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86ab8c:byte
extern unk_bd0140:byte
public sub_8504c0
.text segment byte public use32 'CODE'
sub_8504c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86ab8c]
fstp dword ptr ds:[unk_bd0140]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
