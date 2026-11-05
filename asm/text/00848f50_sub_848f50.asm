.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8585bc:byte
extern unk_858628:byte
extern unk_8e3ee8:byte
public sub_848f50
.text segment byte public use32 'CODE'
sub_848f50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8585bc]
fstp dword ptr ds:[unk_8e3ee8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
