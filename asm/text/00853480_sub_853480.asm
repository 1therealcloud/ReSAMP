.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870fc0:byte
extern unk_c1bfdc:byte
public sub_853480
.text segment byte public use32 'CODE'
sub_853480:
fld dword ptr ds:[unk_870fc0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1bfdc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
