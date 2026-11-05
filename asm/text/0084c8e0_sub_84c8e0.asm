.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f258:byte
extern unk_b61c1c:byte
public sub_84c8e0
.text segment byte public use32 'CODE'
sub_84c8e0:
fld dword ptr ds:[unk_85f258]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b61c1c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
