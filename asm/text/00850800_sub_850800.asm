.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86bf04:byte
extern unk_c02dc4:byte
public sub_850800
.text segment byte public use32 'CODE'
sub_850800:
fld dword ptr ds:[unk_86bf04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02dc4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
