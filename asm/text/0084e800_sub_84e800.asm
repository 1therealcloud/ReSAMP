.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_864e24:byte
extern unk_b7cb90:byte
public sub_84e800
.text segment byte public use32 'CODE'
sub_84e800:
fld dword ptr ds:[unk_864e24]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b7cb90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
