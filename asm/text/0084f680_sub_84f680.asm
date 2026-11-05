.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866d6c:byte
extern unk_baf658:byte
public sub_84f680
.text segment byte public use32 'CODE'
sub_84f680:
fld dword ptr ds:[unk_866d6c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_baf658]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
