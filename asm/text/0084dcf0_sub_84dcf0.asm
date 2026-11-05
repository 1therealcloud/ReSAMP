.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8639a4:byte
extern unk_b71a48:byte
public sub_84dcf0
.text segment byte public use32 'CODE'
sub_84dcf0:
fld dword ptr ds:[unk_8639a4]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b71a48]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
