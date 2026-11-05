.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_baf64c:byte
extern unk_baf650:byte
public sub_84f640
.text segment byte public use32 'CODE'
sub_84f640:
fld dword ptr ds:[unk_baf64c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_baf650]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
