.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866fd8:byte
extern unk_bb7c90:byte
public sub_84fce0
.text segment byte public use32 'CODE'
sub_84fce0:
fld dword ptr ds:[unk_866fd8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb7c90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
