.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b5f86c:byte
extern unk_b5f870:byte
public sub_84c0a0
.text segment byte public use32 'CODE'
sub_84c0a0:
fld dword ptr ds:[unk_b5f86c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b5f870]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
