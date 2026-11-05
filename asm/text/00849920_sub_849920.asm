.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859074:byte
extern unk_969194:byte
public sub_849920
.text segment byte public use32 'CODE'
sub_849920:
fld dword ptr ds:[unk_859074]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_969194]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
