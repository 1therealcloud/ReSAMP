.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b70188:byte
extern unk_b7018c:byte
public sub_84d8e0
.text segment byte public use32 'CODE'
sub_84d8e0:
fld dword ptr ds:[unk_b70188]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b7018c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
