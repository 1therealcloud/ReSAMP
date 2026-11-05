.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866d54:byte
extern unk_baf628:byte
public sub_84f500
.text segment byte public use32 'CODE'
sub_84f500:
fld dword ptr ds:[unk_866d54]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_baf628]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
