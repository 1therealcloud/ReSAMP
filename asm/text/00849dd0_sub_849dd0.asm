.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85997c:byte
extern unk_96c02c:byte
public sub_849dd0
.text segment byte public use32 'CODE'
sub_849dd0:
fld dword ptr ds:[unk_85997c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96c02c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
