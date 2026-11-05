.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b62c7c:byte
extern unk_b62c80:byte
public sub_84cbd0
.text segment byte public use32 'CODE'
sub_84cbd0:
fld dword ptr ds:[unk_b62c7c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b62c80]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
