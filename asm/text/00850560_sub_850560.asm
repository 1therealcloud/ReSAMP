.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86b958:byte
extern unk_c02b84:byte
public sub_850560
.text segment byte public use32 'CODE'
sub_850560:
fld dword ptr ds:[unk_86b958]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02b84]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
