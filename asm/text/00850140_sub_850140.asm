.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_868b28:byte
extern unk_bc40bc:byte
public sub_850140
.text segment byte public use32 'CODE'
sub_850140:
fld dword ptr ds:[unk_868b28]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bc40bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
