.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f090:byte
extern unk_b612a8:byte
public sub_84c370
.text segment byte public use32 'CODE'
sub_84c370:
fld dword ptr ds:[unk_85f090]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b612a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
