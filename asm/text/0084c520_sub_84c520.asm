.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f0f4:byte
extern unk_b612e8:byte
public sub_84c520
.text segment byte public use32 'CODE'
sub_84c520:
fld dword ptr ds:[unk_85f0f4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b612e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
