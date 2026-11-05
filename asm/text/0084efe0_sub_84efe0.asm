.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86695c:byte
extern unk_ba86bc:byte
public sub_84efe0
.text segment byte public use32 'CODE'
sub_84efe0:
fld dword ptr ds:[unk_86695c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_ba86bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
