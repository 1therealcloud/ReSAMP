.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_baf61c:byte
extern unk_baf620:byte
public sub_84f4c0
.text segment byte public use32 'CODE'
sub_84f4c0:
fld dword ptr ds:[unk_baf61c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_baf620]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
