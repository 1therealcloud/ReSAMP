.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859f20:byte
extern unk_a951dc:byte
public sub_84ac60
.text segment byte public use32 'CODE'
sub_84ac60:
fld dword ptr ds:[unk_859f20]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a951dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
