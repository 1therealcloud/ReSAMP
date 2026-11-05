.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_864ff0:byte
extern unk_b9b7d4:byte
public sub_84ea60
.text segment byte public use32 'CODE'
sub_84ea60:
fld dword ptr ds:[unk_864ff0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b9b7d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
