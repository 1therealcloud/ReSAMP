.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866d60:byte
extern unk_baf640:byte
public sub_84f5c0
.text segment byte public use32 'CODE'
sub_84f5c0:
fld dword ptr ds:[unk_866d60]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_baf640]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
