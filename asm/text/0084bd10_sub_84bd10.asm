.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85be04:byte
extern unk_b4dbdc:byte
public sub_84bd10
.text segment byte public use32 'CODE'
sub_84bd10:
fld dword ptr ds:[unk_85be04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b4dbdc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
