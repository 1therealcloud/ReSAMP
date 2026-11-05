.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859cf0:byte
extern unk_a9083c:byte
public sub_84a6a0
.text segment byte public use32 'CODE'
sub_84a6a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859cf0]
fstp dword ptr ds:[unk_a9083c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
