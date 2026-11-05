.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872514:byte
extern unk_c3a1e4:byte
public sub_8544f0
.text segment byte public use32 'CODE'
sub_8544f0:
fld dword ptr ds:[unk_872514]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c3a1e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
