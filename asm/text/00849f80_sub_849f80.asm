.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859a80:byte
extern unk_96f034:byte
public sub_849f80
.text segment byte public use32 'CODE'
sub_849f80:
fld dword ptr ds:[unk_859a80]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96f034]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
