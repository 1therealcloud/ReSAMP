.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85f178:byte
extern unk_b6136c:byte
public sub_84c600
.text segment byte public use32 'CODE'
sub_84c600:
fld dword ptr ds:[unk_85f178]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b6136c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
