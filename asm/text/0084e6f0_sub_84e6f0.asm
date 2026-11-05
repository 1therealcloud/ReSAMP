.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_864dfc:byte
extern unk_b7c488:byte
public sub_84e6f0
.text segment byte public use32 'CODE'
sub_84e6f0:
fld dword ptr ds:[unk_864dfc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b7c488]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
