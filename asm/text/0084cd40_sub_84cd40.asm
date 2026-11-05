.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f43c:byte
extern unk_b6b96c:byte
public sub_84cd40
.text segment byte public use32 'CODE'
sub_84cd40:
fld dword ptr ds:[unk_85f43c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b6b96c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
