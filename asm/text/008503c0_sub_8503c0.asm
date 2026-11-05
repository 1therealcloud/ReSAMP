.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86a460:byte
extern unk_bd0120:byte
public sub_8503c0
.text segment byte public use32 'CODE'
sub_8503c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86a460]
fstp dword ptr ds:[unk_bd0120]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
