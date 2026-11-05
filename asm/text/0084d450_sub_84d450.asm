.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_862e24:byte
extern unk_b6bb08:byte
public sub_84d450
.text segment byte public use32 'CODE'
sub_84d450:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_862e24]
fstp dword ptr ds:[unk_b6bb08]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
