.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f108:byte
extern unk_b61300:byte
public sub_84c540
.text segment byte public use32 'CODE'
sub_84c540:
fld dword ptr ds:[unk_85f108]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b61300]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
