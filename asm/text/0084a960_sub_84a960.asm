.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859eb0:byte
extern unk_a95178:byte
public sub_84a960
.text segment byte public use32 'CODE'
sub_84a960:
fld dword ptr ds:[unk_859eb0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a95178]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
