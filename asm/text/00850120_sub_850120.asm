.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_868b0c:byte
extern unk_bc408c:byte
public sub_850120
.text segment byte public use32 'CODE'
sub_850120:
fld dword ptr ds:[unk_868b0c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bc408c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
