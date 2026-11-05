.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870f48:byte
extern unk_c1aeb4:byte
public sub_853380
.text segment byte public use32 'CODE'
sub_853380:
fld dword ptr ds:[unk_870f48]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1aeb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
