.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872a90:byte
extern unk_c81454:byte
public sub_855530
.text segment byte public use32 'CODE'
sub_855530:
fld dword ptr ds:[unk_872a90]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c81454]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
