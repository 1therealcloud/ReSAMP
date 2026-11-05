.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872990:byte
extern unk_c79a8c:byte
public sub_855190
.text segment byte public use32 'CODE'
sub_855190:
fld dword ptr ds:[unk_872990]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c79a8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
