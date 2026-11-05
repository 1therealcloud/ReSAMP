.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86a414:byte
extern unk_bd0104:byte
public sub_850300
.text segment byte public use32 'CODE'
sub_850300:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86a414]
fstp dword ptr ds:[unk_bd0104]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
