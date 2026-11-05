.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bd00ec:byte
extern unk_bd00f0:byte
public sub_850280
.text segment byte public use32 'CODE'
sub_850280:
fld dword ptr ds:[unk_bd00ec]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bd00f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
