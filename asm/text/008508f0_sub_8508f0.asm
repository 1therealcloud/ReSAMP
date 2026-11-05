.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86bf10:byte
extern unk_c03a40:byte
public sub_8508f0
.text segment byte public use32 'CODE'
sub_8508f0:
fld dword ptr ds:[unk_86bf10]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c03a40]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
