.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c09834:byte
extern unk_c09838:byte
public sub_850e50
.text segment byte public use32 'CODE'
sub_850e50:
fld dword ptr ds:[unk_c09834]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c09838]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
