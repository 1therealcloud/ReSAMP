.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85c6e8:byte
extern unk_b4ea38:byte
public sub_84bfb0
.text segment byte public use32 'CODE'
sub_84bfb0:
fld dword ptr ds:[unk_85c6e8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b4ea38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
