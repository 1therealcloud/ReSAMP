.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b7296c:byte
extern unk_b72970:byte
public sub_84dfd0
.text segment byte public use32 'CODE'
sub_84dfd0:
fld dword ptr ds:[unk_b7296c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b72970]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
