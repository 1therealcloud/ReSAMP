.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859f54:byte
extern unk_a95794:byte
public sub_84ade0
.text segment byte public use32 'CODE'
sub_84ade0:
fld dword ptr ds:[unk_859f54]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a95794]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
