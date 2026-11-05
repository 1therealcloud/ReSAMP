.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b79524:byte
extern unk_b79528:byte
public sub_84e6a0
.text segment byte public use32 'CODE'
sub_84e6a0:
fld dword ptr ds:[unk_b79524]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b79528]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
