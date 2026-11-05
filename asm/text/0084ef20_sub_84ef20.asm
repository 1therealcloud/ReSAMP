.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8665b0:byte
extern unk_ba82e4:byte
public sub_84ef20
.text segment byte public use32 'CODE'
sub_84ef20:
fld dword ptr ds:[unk_8665b0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_ba82e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
