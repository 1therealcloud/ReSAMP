.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866d18:byte
extern unk_baf610:byte
public sub_84f440
.text segment byte public use32 'CODE'
sub_84f440:
fld dword ptr ds:[unk_866d18]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_baf610]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
