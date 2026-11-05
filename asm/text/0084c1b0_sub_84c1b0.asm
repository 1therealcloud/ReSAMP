.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f060:byte
extern unk_b5f89c:byte
public sub_84c1b0
.text segment byte public use32 'CODE'
sub_84c1b0:
fld dword ptr ds:[unk_85f060]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b5f89c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
