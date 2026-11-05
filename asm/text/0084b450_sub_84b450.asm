.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85a5ac:byte
extern unk_a9ad98:byte
public sub_84b450
.text segment byte public use32 'CODE'
sub_84b450:
fld dword ptr ds:[unk_85a5ac]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9ad98]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
