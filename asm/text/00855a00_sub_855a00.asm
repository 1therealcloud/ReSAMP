.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872bdc:byte
extern unk_c89190:byte
public sub_855a00
.text segment byte public use32 'CODE'
sub_855a00:
fld dword ptr ds:[unk_872bdc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c89190]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
