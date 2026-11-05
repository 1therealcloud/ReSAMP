.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85c664:byte
extern unk_b4e75c:byte
public sub_84be50
.text segment byte public use32 'CODE'
sub_84be50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85c664]
fstp dword ptr ds:[unk_b4e75c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
