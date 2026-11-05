.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86af94:byte
extern unk_bd0150:byte
public sub_850540
.text segment byte public use32 'CODE'
sub_850540:
fld dword ptr ds:[unk_86af94]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bd0150]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
