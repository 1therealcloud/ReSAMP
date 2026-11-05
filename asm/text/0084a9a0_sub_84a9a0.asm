.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859eb4:byte
extern unk_a95180:byte
public sub_84a9a0
.text segment byte public use32 'CODE'
sub_84a9a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859eb4]
fstp dword ptr ds:[unk_a95180]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
