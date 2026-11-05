.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f084:byte
extern unk_b61290:byte
public sub_84c2b0
.text segment byte public use32 'CODE'
sub_84c2b0:
fld dword ptr ds:[unk_85f084]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b61290]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
