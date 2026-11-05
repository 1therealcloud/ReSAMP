.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872aa4:byte
extern unk_c87b0c:byte
public sub_855630
.text segment byte public use32 'CODE'
sub_855630:
fld dword ptr ds:[unk_872aa4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c87b0c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
