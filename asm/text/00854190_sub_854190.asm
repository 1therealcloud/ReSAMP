.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8722ec:byte
extern unk_c2b978:byte
public sub_854190
.text segment byte public use32 'CODE'
sub_854190:
fld dword ptr ds:[unk_8722ec]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c2b978]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
