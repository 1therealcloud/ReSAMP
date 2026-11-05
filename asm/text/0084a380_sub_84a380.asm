.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_97f640:byte
extern unk_97f644:byte
public sub_84a380
.text segment byte public use32 'CODE'
sub_84a380:
fld dword ptr ds:[unk_97f640]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_97f644]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
