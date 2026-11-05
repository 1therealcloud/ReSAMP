.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859bc0:byte
extern unk_97f634:byte
public sub_84a300
.text segment byte public use32 'CODE'
sub_84a300:
fld dword ptr ds:[unk_859bc0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_97f634]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
