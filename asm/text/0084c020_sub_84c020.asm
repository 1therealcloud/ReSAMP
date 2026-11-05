.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85eea4:byte
extern unk_b5f860:byte
public sub_84c020
.text segment byte public use32 'CODE'
sub_84c020:
fld dword ptr ds:[unk_85eea4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b5f860]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
