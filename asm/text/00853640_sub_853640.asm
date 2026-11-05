.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8714b0:byte
extern unk_c1c824:byte
public sub_853640
.text segment byte public use32 'CODE'
sub_853640:
fld dword ptr ds:[unk_8714b0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1c824]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
